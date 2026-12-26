package dev.vust.knowtrace

import android.content.res.Configuration
import android.os.Build
import android.view.View
import android.view.Window
import android.view.WindowInsets
import android.view.WindowInsetsController
import android.view.inputmethod.InputMethodManager
import androidx.annotation.RequiresApi

/**
 * 小米安全键盘重新绑定期间，首次显示请求可能早于输入法会话建立。
 * 只跟踪登录框之间的一次交接。单纯收起键盘不会触发补发。
 */
@RequiresApi(Build.VERSION_CODES.R)
internal class LoginImeSwitch(private val window: Window) :
    WindowInsetsController.OnControllableInsetsChangedListener {
    private val ime = WindowInsets.Type.ime()
    private val timeout = Runnable { cancel() }
    private val check = Runnable { showIfReady() }
    private var editor: View? = null
    private var lostControl = false
    private var startedHidden = false

    /** 主动收起后再点另一个框也会切换输入法。有实体键盘时只接续已打开的软键盘。 */
    fun watch() {
        cancel()
        val view = window.currentFocus ?: return
        val controller = window.insetsController ?: return
        if (!view.hasWindowFocus()) return
        val config = view.resources.configuration
        val visible = view.rootWindowInsets?.isVisible(ime) == true
        if (!visible && config.keyboard != Configuration.KEYBOARD_NOKEYS &&
            config.hardKeyboardHidden == Configuration.HARDKEYBOARDHIDDEN_NO
        ) return
        startedHidden = !visible
        editor = view
        controller.addOnControllableInsetsChangedListener(this)
        // 仅限制监听寿命。键盘仍可正常使用时，到期直接清理，不发起显示请求。
        view.postDelayed(timeout, 1000)
    }

    /** 键盘控制权可能反复交接，只有重新取得控制权后才检查新连接。 */
    override fun onControllableInsetsChanged(controller: WindowInsetsController, types: Int) {
        val view = editor ?: return
        view.removeCallbacks(check)
        if (types and ime == 0) {
            lostControl = true
        } else if (lostControl || startedHidden) {
            view.postOnAnimation(check)
        }
    }

    /** 控制权可能先于输入连接恢复。连接可用且键盘仍隐藏才补发一次。 */
    private fun showIfReady() {
        val view = editor ?: return
        if (window.currentFocus !== view || !view.hasWindowFocus() ||
            !view.isShown || view.rootWindowInsets?.isVisible(ime) != false
        ) return cancel()
        val manager = view.context.getSystemService(InputMethodManager::class.java)
        val ready = manager.isActive(view) && manager.isAcceptingText
        // 原先隐藏时窗口控制权可能不变，改用旧输入连接断开、新连接可用作为交接信号。
        if (!ready) lostControl = true
        if (!lostControl || !ready) {
            view.postOnAnimation(check)
            return
        }
        cancel()
        manager.showSoftInput(view, 0)
    }

    /** 失焦、离开登录页和下一次切换都会撤销旧请求。 */
    fun cancel() {
        val view = editor ?: return
        editor = null
        lostControl = false
        view.removeCallbacks(timeout)
        view.removeCallbacks(check)
        window.insetsController?.removeOnControllableInsetsChangedListener(this)
    }
}
