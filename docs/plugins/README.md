# Plugins y Dependencias

## l4d2_commcore

Rol:

- runtime base de texto
- engancha `say`, `say_team`, `server_cvar`, `player_connect`, `player_disconnect`, `player_changename`, `player_team`, `SayText2` y `TextMsg`

Comando:

- `sm_l4d2_commcore_status`

ConVars principales:

- `l4d2_commcore_debug_mask`
- `l4d2_commcore_noise_enabled`

Library publica:

- `l4d2_commcore`

Hooks principales de chat:

- `L4D2Comm_OnChatMessage`
- `L4D2Comm_OnChatRender`
- `L4D2Comm_OnChatMessage_Blocked`
- `L4D2Comm_OnChatMessage_Rendered_Post`

## l4d2_commguard

Rol:

- runtime unificado de restricciones de chat y voz
- consulta un provider activo de castigos

Providers soportados:

- `basecomm`
- `sourcecomms++`
- `bansystem_comm`

La integración con BanSystem requiere Comm 2.3.0 o posterior, que exporta
`BSComm_GetResolvedCommType` junto a `BSComm_IsClientBanned`. Ambas consultas
representan la sanción activa; no consultan a CommGuard para resolverla.
CommGuard prioriza este proveedor sobre SourceComms y BaseComm. El bloqueo de
texto necesita CommCore y `l4d2_commguard_chat_enabled=1`.

Para voz, CommGuard resuelve el estado que consumen sus satélites; no aplica
por sí solo un mute global a todos los equipos. BanSystem Comm conserva su
aplicación de voz del motor. Los avisos de BanSystem usan por separado
`BSComm_IsClientRestrictionEffective` para evitar anunciar una restricción
resuelta que todavía no se puede aplicar.

Comando:

- `sm_l4d2_commguard_status`

ConVars principales:

- `l4d2_commguard_debug_mask`
- `l4d2_commguard_chat_enabled`
- `l4d2_commguard_voice_enabled`

Library publica:

- `l4d2_commguard`

Hooks principales de voz:

- `L4D2CommGuard_OnVoiceBlockCheck`
- `L4D2CommGuard_OnVoiceBlockResolved`
- `L4D2CommGuard_OnClientVoiceBlockChanged`

## l4d2_commrelay

Rol:

- relay de chat de equipo a spec/SourceTV
- relay de voz a espectadores

Comandos:

- `sm_hear [on|off|status]`
- `sm_listen [on|off|status]`
- `sm_l4d2_commrelay_status`

ConVars principales:

- `l4d2_commrelay_debug_mask`
- `l4d2_commrelay_chat_enabled`
- `l4d2_commrelay_chat_spec_team`
- `l4d2_commrelay_chat_sourcetv_team`
- `l4d2_commrelay_voice_enabled`
- `l4d2_commrelay_voice_default_enabled`
- `l4d2_commrelay_voice_survivor`
- `l4d2_commrelay_voice_infected`

Dependencias:

- requiere `l4d2_commcore`
- usa `l4d2_commguard` si esta presente
- usa `clientprefs` para guardar la preferencia de voz

Library publica:

- `l4d2_commrelay`

## l4d2_chatnoise

Rol:

- suprime ruido de chat del juego o de SourceMod

Comando:

- `sm_l4d2_chatnoise_status`

ConVars principales:

- `l4d2_chatnoise_debug_mask`
- `l4d2_chatnoise_enabled`
- `l4d2_chatnoise_suppress_player_connect`
- `l4d2_chatnoise_suppress_player_disconnect`
- `l4d2_chatnoise_suppress_player_team`
- `l4d2_chatnoise_suppress_server_cvar`
- `l4d2_chatnoise_suppress_name_change`
- `l4d2_chatnoise_suppress_sm_cvar_change`

Dependencias:

- requiere `l4d2_commcore`

## l4d2_chatlog

Rol:

- escribe auditoria de chat y lifecycle a archivo
- puede escribir joins a MySQL, PostgreSQL o SQLite y exponer consultas admin

Comandos:

- `sm_l4d2_chatlog_status`
- `sm_l4d2_chatlog_sql_reconnect`
- `sm_l4d2_chatlog_join_summary`
- `sm_l4d2_chatlog_join_history`
- `sm_l4d2_chatlog_join_related`
- `sm_l4d2_chatlog_join_ip`

ConVars principales:

- `l4d2_chatlog_debug_mask`
- `l4d2_chatlog_enabled`
- `l4d2_chatlog_log_public`
- `l4d2_chatlog_log_team`
- `l4d2_chatlog_log_blocked`
- `l4d2_chatlog_log_console`
- `l4d2_chatlog_log_connect`
- `l4d2_chatlog_log_disconnect`
- `l4d2_chatlog_log_name_change`
- `l4d2_chatlog_log_player_team`
- `l4d2_chatlog_detail`
- `l4d2_chatlog_join_audit`
- `l4d2_chatlog_sql_enabled`
- `l4d2_chatlog_sql_config`
- `l4d2_chatlog_sql_server_id`

Dependencias:

- requiere `l4d2_commcore`
- usa `geoip.ext` para pais/IP
- usa MySQL, PostgreSQL o SQLite cuando `l4d2_chatlog_sql_enabled = 1`

## Recarga de dependencias

CommGuard y CommRelay 0.3.1 hacen el inventario de proveedores en
`OnAllPluginsLoaded`.
Los callbacks de biblioteca sólo actualizan presencia y reconciliación pendiente;
las consultas de voz se ejecutan después desde un punto seguro. CommGuard no
consulta proveedores en la carga tardía temprana, y CommRelay conserva las
cookies pero aplaza sus overrides hasta terminar el inventario. La prioridad
BanSystem, SourceComms y BaseComm, las ConVars y las restricciones permanecen
iguales. Al retirarse un proveedor se recalcula el fallback vigente.

`make check-lifecycle` ejecuta funciones productivas con natives modeladas y
ASan/UBSan: altas/bajas coalescidas, prioridad, recarga y bloqueo de voz del relay.
El build lo incluye como gate. No acredita enlace real de natives ni gameplay.
Las descargas de CommRelay siguen restaurando los overrides de escucha.
