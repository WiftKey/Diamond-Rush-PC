return function(P)
local a,b,c,d,e,f,g,h,i,GloftDIRU=P.a,P.b,P.c,P.d,P.e,P.f,P.g,P.h,P.i,P.app
function P.newa()
  return {
    a_I=0,
    b_I=0,
    a_Z=0,
    a_S=0,
    e_I=0,
  }
end
a.c_I=0
a.d_I=0
a.f_I=0
a.g_I=0
function P.newb()
  return {
  }
end
b.a_B=0
b.b_B=0
b.a_I=0
b.c_B=0
b.d_B=0
b.a_Z=0
b.b_I=0
function P.newc()
  return {
    a_I=0,
    b_J=0,
    b_I=0,
    a_Z=0,
    c_I=0,
    d_I=0,
    e_I=0,
    f_I=0,
    g_I=0,
    b_Z=0,
    h_I=0,
  }
end
c.a_J=0
function P.newd()
  return {
  }
end
function P.newe()
  return {
    a_Z=0,
    d_I=0,
  }
end
e.a_I=0
e.b_I=0
e.c_I=0
function P.newf()
  return {
  }
end
function P.newg()
  return {
    a_I=0,
    b_I=0,
    c_I=0,
    d_I=0,
    e_I=0,
    f_I=0,
    g_I=0,
    h_I=0,
  }
end
function P.newi()
  local player={}
  for field in ([[
    a_I b_I a_Z b_Z c_I d_I c_Z e_I f_I g_I
    h_I i_I j_I d_Z e_Z a_B k_I l_I m_I n_I
    o_I p_I q_I r_I f_Z s_I t_I u_I v_I w_I
    x_I y_I z_I g_Z A_I B_I C_I D_I E_I F_I
    G_I H_I h_Z i_Z I_I J_I K_I L_I M_I N_I
    O_I b_B c_B d_B e_B f_B g_B j_Z gemsLeft Q_I
    R_I S_I T_I h_B U_I V_I l_Z m_Z X_I Y_I
    i_B Z_I aa_I ab_I ac_I n_Z bossState bossTimer bossHits ag_I
    ah_I ai_I o_Z p_Z q_Z r_Z aj_I ak_I al_I am_I
    an_I j_B k_B lives worldId levelId cameraX cameraY at_I au_I
    mapWidth mapHeight ax_I ay_I az_I aA_I aB_I aC_I aD_I aE_I
    aF_I aG_I aH_I aI_I aJ_I aK_I aL_I aM_I s_Z a_J
    t_Z playerX playerY moveLeft playerFlags freezeTicks u_Z goldKeys silverKeys v_Z
    health aW_I b_J pushTimer aY_I gems ba_I bb_I bc_I bd_I
    be_I bf_I o_B bg_I bh_I bi_I bj_I bk_I bl_I bm_I
    w_Z bn_I x_Z bo_I bp_I bq_I br_I bs_I bt_I bu_I
    bv_I bw_I bx_I by_I bz_I bA_I bB_I bC_I y_Z bD_I
    cellX cellY bG_I bH_I bI_I bJ_I bK_I bL_I bM_I bN_I
    bO_I bP_I bQ_I bR_I bS_I bT_I bU_I bV_I bW_I bX_I
    bY_I bZ_I ca_I cb_I z_Z cc_I cd_I p_B q_B A_Z
    ce_I cf_I cg_I ch_I c_J d_J B_Z C_Z ci_I cj_I
    ck_I cl_I co_I cp_I cq_I cr_I cs_I ct_I r_B e_J
    f_J g_J E_Z F_Z G_Z H_Z I_Z J_Z K_Z L_Z
    M_Z cu_I cv_I cw_I N_Z O_Z cx_I cy_I P_Z Q_Z
    cz_I cA_I R_Z S_Z cB_I cI_I cJ_I cK_I cL_I cP_I
    cQ_I cR_I cS_I cT_I cU_I cV_I T_Z h_J cW_I cX_I
    cY_I cZ_I da_I db_I dc_I dd_I i_J de_I j_J W_Z
    X_Z Y_Z Z_Z aa_Z df_I t_B u_B ab_Z k_J ac_Z
    dj_I ad_Z l_J m_J ae_Z af_Z n_J ag_Z ah_Z ai_Z
    aj_Z dk_I dl_I dm_I dn_I al_Z am_Z ds_I dt_I du_I
    v_B dv_I dw_I dx_I dy_I dz_I w_B dA_I dB_I x_B
    y_B dC_I dD_I dE_I z_B dF_I dG_I dH_I A_B dI_I
    dJ_I dK_I dL_I dM_I dN_I dO_I dP_I dQ_I dR_I dS_I
    dT_I dU_I dV_I dW_I ao_Z ap_Z dX_I dY_I dZ_I ea_I
    ec_I ed_I ee_I ef_I eg_I eh_I ei_I ej_I aq_Z ar_Z
    as_Z ek_I el_I em_I en_I eo_I at_Z au_Z av_Z o_J
    ep_I aw_Z ax_Z eq_I er_I p_J et_I eu_I ev_I ew_I
  ]]):gmatch("%S+") do player[field]=0 end
  return player
end
i.k_Z=0
i.keyMask=0
i.state=0
i.m_B=0
i.tick=0
i.frames=0
i.cm_I=0
i.cn_I=0
i.D_Z=0
i.cC_I=0
i.cD_I=0
i.cE_I=0
i.cF_I=0
i.cG_I=0
i.cH_I=0
i.cM_I=0
i.cN_I=0
i.cO_I=0
i.U_Z=0
i.V_Z=0
i.s_B=0
i.dg_I=0
i.dh_I=0
i.di_I=0
i.ak_Z=0
i.do_I=0
i.dp_I=0
i.dq_I=0
i.dr_I=0
i.an_Z=0
i.eb_I=0
i.es_I=0
require("graphics.atlas")(P)
require("graphics.texture_cache")(P)
require("graphics.frames")(P)
require("graphics.decoder")(P)
require("graphics.font")(P)
require("world.grid")(P)
require("story.cutscenes")(P)
require("story.scenes")(P)
require("story.commands")(P)
require("story.timeline")(P)
require("story.dialogues")(P)
require("core.random")(P)
require("ui.gallery")(P)
require("core.constants")(P)
require("graphics.animations")(P)
require("player.player")(P)
require("core.initial")(P)
require("player.health")(P)
require("core.states")(P)
require("input.keyboard")(P)
require("core.clock")(P)
require("core.gamestate")(P)
require("ui.main_menu")(P)
require("ui.menu_actions")(P)
require("ui.menu_states")(P)
require("world.preload")(P)
require("world.loading")(P)
require("graphics.palettes")(P)
require("graphics.variants")(P)
require("graphics.resources")(P)
require("graphics.unload")(P)
require("audio.events")(P)
require("graphics.sprites")(P)
require("save.profile")(P)
require("world.progression")(P)
require("world.level_loader")(P)
require("graphics.renderer")(P)
require("ui.world_map")(P)
require("ui.map_controls")(P)
require("graphics.scene")(P)
require("graphics.terrain")(P)
require("graphics.entity_layer")(P)
require("graphics.background")(P)
require("graphics.foreground")(P)
require("ui.panels")(P)
require("ui.menus")(P)
require("ui.dialogues")(P)
require("ui.hud")(P)
require("ui.counters")(P)
require("player.animation")(P)
require("graphics.stones")(P)
require("graphics.objects")(P)
require("graphics.details")(P)
require("graphics.actors")(P)
require("graphics.effects")(P)
require("ui.results")(P)
require("input.states")(P)
require("input.menus")(P)
require("player.controls")(P)
require("input.menu")(P)
require("items.hammer")(P)
require("items.ice_hammer")(P)
require("player.actions")(P)
require("world.simulation")(P)
require("mechanics.interactions")(P)
require("mechanics.events")(P)
require("world.results")(P)
require("graphics.particles")(P)
require("player.respawn")(P)
require("mechanics.reactions")(P)
require("player.combat")(P)
require("mechanics.triggers")(P)
require("mechanics.spikes")(P)
require("items.compass")(P)
require("bosses.update")(P)
require("bosses.knight")(P)
require("bosses.base")(P)
require("bosses.anaconda")(P)
require("bosses.yeti_start")(P)
require("bosses.yeti")(P)
require("mechanics.hazards")(P)
require("graphics.camera")(P)
require("player.movement")(P)
require("core.pause")(P)
require("world.reset")(P)
require("world.tiles")(P)
require("world.viewport")(P)
require("world.cells")(P)
require("mechanics.objects")(P)
require("enemies.movement")(P)
require("enemies.behaviour")(P)
require("mechanics.icicles")(P)
require("mechanics.explosions")(P)
require("mechanics.brazier")(P)
require("mechanics.contact")(P)
require("items.pickups")(P)
require("enemies.path")(P)
require("enemies.pursuit")(P)
require("mechanics.activation")(P)
require("mechanics.fire")(P)
require("enemies.patrol")(P)
require("mechanics.traps")(P)
require("enemies.guard")(P)
require("mechanics.spike_damage")(P)
require("mechanics.obstacles")(P)
require("mechanics.impacts")(P)
require("mechanics.checkpoints")(P)
require("mechanics.collisions")(P)
require("mechanics.gravity")(P)
require("items.gems")(P)
require("graphics.loader")(P)
require("core.bytes")(P)
require("input.bindings")(P)
require("mechanics.water")(P)
require("mechanics.flow")(P)
require("mechanics.liquid")(P)
require("mechanics.flood")(P)
require("ui.tips")(P)
require("ui.text")(P)
require("ui.navigation")(P)
require("ui.selection")(P)
require("ui.level_select")(P)
require("ui.details")(P)
require("ui.map")(P)
require("ui.nodes")(P)
require("world.nodes")(P)
require("ui.overlay")(P)
require("ui.credits")(P)
require("ui.transitions")(P)
require("story.triggers")(P)
require("localization.text")(P)
for _,t in ipairs({a,b,c,d,e,f,g,i}) do if t.boot then t.boot() end end
end
