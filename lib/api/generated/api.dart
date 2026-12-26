//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

library openapi.api;

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:collection/collection.dart';
import 'package:http/http.dart';
import 'package:intl/intl.dart';
import 'package:meta/meta.dart';

part 'api_client.dart';
part 'api_helper.dart';
part 'api_exception.dart';
part 'auth/authentication.dart';
part 'auth/api_key_auth.dart';
part 'auth/oauth.dart';
part 'auth/http_basic_auth.dart';
part 'auth/http_bearer_auth.dart';

part 'api/default_api.dart';

part 'model/account.dart';
part 'model/active.dart';
part 'model/annotation_change.dart';
part 'model/annotation_changes.dart';
part 'model/annotation_result.dart';
part 'model/annotation_source.dart';
part 'model/api_error.dart';
part 'model/appearance.dart';
part 'model/article_detail.dart';
part 'model/assignment.dart';
part 'model/attachment_entry.dart';
part 'model/audit_record.dart';
part 'model/audit_record_context.dart';
part 'model/authorized_project.dart';
part 'model/avatar.dart';
part 'model/avatar_frame.dart';
part 'model/backup_settings.dart';
part 'model/badge_receipt.dart';
part 'model/badge_selection.dart';
part 'model/cleanup_confirmation.dart';
part 'model/cleanup_policy.dart';
part 'model/context_add.dart';
part 'model/context_edit.dart';
part 'model/context_entry.dart';
part 'model/context_event.dart';
part 'model/context_result.dart';
part 'model/contribution_profile200_response.dart';
part 'model/convert.dart';
part 'model/create_annotation.dart';
part 'model/create_share.dart';
part 'model/created_workspace.dart';
part 'model/credentials.dart';
part 'model/default_project.dart';
part 'model/default_workspace.dart';
part 'model/delete_annotation.dart';
part 'model/delete_note_api_v1_memos_id_delete200_response.dart';
part 'model/deletion.dart';
part 'model/deletion_preview.dart';
part 'model/document_entry.dart';
part 'model/document_entry_reference_impact_inner.dart';
part 'model/document_export.dart';
part 'model/document_reference.dart';
part 'model/draft_entry.dart';
part 'model/draft_meta.dart';
part 'model/edit_annotation.dart';
part 'model/feedback.dart';
part 'model/folder_data.dart';
part 'model/folder_entry.dart';
part 'model/grant.dart';
part 'model/handover.dart';
part 'model/handover_space.dart';
part 'model/health_result.dart';
part 'model/identity_api_v1_tokens_current_get200_response.dart';
part 'model/identity_api_v1_tokens_current_get200_response_workspaces_inner.dart';
part 'model/instance_statistics.dart';
part 'model/instance_statistics_counts.dart';
part 'model/instance_statistics_projects_inner.dart';
part 'model/instance_statistics_storage.dart';
part 'model/knowledge_source.dart';
part 'model/limits.dart';
part 'model/link.dart';
part 'model/membership.dart';
part 'model/memo_entry.dart';
part 'model/named.dart';
part 'model/new_user.dart';
part 'model/note.dart';
part 'model/password.dart';
part 'model/personal_activity_entry.dart';
part 'model/personal_annotation.dart';
part 'model/profile_summary.dart';
part 'model/profile_summary_badge.dart';
part 'model/profile_summary_stats.dart';
part 'model/project_context.dart';
part 'model/project_entry.dart';
part 'model/project_purge_preview.dart';
part 'model/project_transfer_details.dart';
part 'model/purge.dart';
part 'model/purge_project.dart';
part 'model/purge_workspace.dart';
part 'model/resource_location.dart';
part 'model/restore.dart';
part 'model/revision_detail.dart';
part 'model/revision_entry.dart';
part 'model/role_input.dart';
part 'model/room.dart';
part 'model/room_create.dart';
part 'model/room_identity.dart';
part 'model/room_image.dart';
part 'model/room_join.dart';
part 'model/room_member.dart';
part 'model/room_message.dart';
part 'model/room_ok.dart';
part 'model/room_page.dart';
part 'model/room_post.dart';
part 'model/room_publish.dart';
part 'model/room_receipt.dart';
part 'model/room_reference.dart';
part 'model/room_reference_input.dart';
part 'model/save.dart';
part 'model/search_hit.dart';
part 'model/server_capabilities.dart';
part 'model/share_audit_context.dart';
part 'model/sharing.dart';
part 'model/sharing_rule.dart';
part 'model/sharing_state.dart';
part 'model/sharing_state_notices_inner.dart';
part 'model/startup_status.dart';
part 'model/success.dart';
part 'model/token_audit_context.dart';
part 'model/token_scope.dart';
part 'model/token_update.dart';
part 'model/transfer_project.dart';
part 'model/tree_move.dart';
part 'model/visit.dart';
part 'model/workspace_entry.dart';


/// An [ApiClient] instance that uses the default values obtained from
/// the OpenAPI specification file.
var defaultApiClient = ApiClient();

const _delimiters = {'csv': ',', 'ssv': ' ', 'tsv': '\t', 'pipes': '|'};
const _dateEpochMarker = 'epoch';
const _deepEquality = DeepCollectionEquality();
final _dateFormatter = DateFormat('yyyy-MM-dd');
final _regList = RegExp(r'^List<(.*)>$');
final _regSet = RegExp(r'^Set<(.*)>$');
final _regMap = RegExp(r'^Map<String,(.*)>$');

bool _isEpochMarker(String? pattern) => pattern == _dateEpochMarker || pattern == '/$_dateEpochMarker/';
