// 只接收当前图表源码，不加载文章或外部资源。
window.renderState = 0
window.draw = async function draw(source) {
  try {
    mermaid.initialize({startOnLoad:false, securityLevel:'strict', htmlLabels:false, suppressErrorRendering:true, theme:'base', look:'classic', maxTextSize:50000})
    const {svg} = await mermaid.render('diagram', source)
    const output = document.querySelector('main')
    output.innerHTML = svg
    output.querySelectorAll('a, image, script, foreignObject').forEach(el => el.replaceWith(...el.childNodes))
    window.renderState = 1
  } catch {
    window.renderState = -1
  }
}
