# Surface-layer / roughness parameters for LHS (Latin hypercube sampling) experiments.
# Used only when the *.LHS source files are swapped in. Defaults leave the LHS
# physics at its reference values (single value, shared by all domains).
#
rconfig   real     czil_lhs1              namelist,physics      1            0.1      rh       "czil_lhs1"   "LHS: Czil in sfclayrev (iz0tlnd=1); constant value, or value at Tsfc maximum if czil_diurnal_lhs"  ""
rconfig   real     czil_lhs2              namelist,physics      1            0.1      rh       "czil_lhs2"   "LHS: Czil at Tsfc minimum (used only if czil_diurnal_lhs)"  ""
rconfig   logical  czil_diurnal_lhs       namelist,physics      1            .false.  rh       "czil_diurnal_lhs" "LHS: .true. = diurnal blend of czil_lhs1/2; .false. = constant czil_lhs1"  ""
rconfig   real     czil_hmax_lhs          namelist,physics      1            14.5     rh       "czil_hmax_lhs" "LHS: local solar hour of Tsfc maximum (czil = czil_lhs1)"  ""
rconfig   real     czil_hmin_lhs          namelist,physics      1            5.5      rh       "czil_hmin_lhs" "LHS: local solar hour of Tsfc minimum (czil = czil_lhs2)"  ""
rconfig   real     cb05_a_lhs             namelist,physics      1            6.1      rh       "cb05_a_lhs"  "LHS: stable psim coefficient a (Cheng and Brutsaert 2005)"  ""
rconfig   real     cb05_b_lhs             namelist,physics      1            2.5      rh       "cb05_b_lhs"  "LHS: stable psim exponent b (Cheng and Brutsaert 2005)"  ""
rconfig   real     cb05_c_lhs             namelist,physics      1            5.3      rh       "cb05_c_lhs"  "LHS: stable psih coefficient c (Cheng and Brutsaert 2005)"  ""
rconfig   real     cb05_d_lhs             namelist,physics      1            1.1      rh       "cb05_d_lhs"  "LHS: stable psih exponent d (Cheng and Brutsaert 2005)"  ""
rconfig   real     zeta_m_lhs             namelist,physics      1            -0.15    rh       "zeta_m_lhs"  "LHS: matching z/L (<0) for unstable au/ah in sfclayrev"  ""
rconfig   real     karman_lhs             namelist,physics      1            0.4      rh       "karman_lhs"  "LHS: von Karman constant (sets KARMAN in module_model_constants)"  ""
rconfig   real     znt_lhs                namelist,physics      1            1.0      rh       "znt_lhs"     "LHS: land roughness scale factor (init ZNT/Z0 and Noah Z0MIN/Z0MAX)"  ""
#
# sfclayrev internals written to history (filled in sf_sfclayrev_run; -999 = not computed at that point)
state   real   VISC           ij     misc        1         -     h         "VISC"                "SFCLAYREV KINEMATIC VISCOSITY OF AIR (-999 = NOT COMPUTED)"           "m2 s-1"
state   real   RESTAR         ij     misc        1         -     h         "RESTAR"              "SFCLAYREV ROUGHNESS REYNOLDS NUMBER (-999 = NOT COMPUTED)"            ""
state   real   Z0T            ij     misc        1         -     h         "Z0T"                 "SFCLAYREV THERMAL ROUGHNESS LENGTH (-999 = NOT COMPUTED)"             "m"
state   real   ZL_CZIL        ij     misc        1         -     h         "ZL_CZIL"             "SFCLAYREV ROUGHNESS USED IN LAND CZIL BRANCH (-999 = NOT COMPUTED)"   "m"
state   real   SCR3           ij     misc        1         -     h         "SCR3"                "SFCLAYREV LOWEST-LEVEL TEMPERATURE (SCR3 = T1D)"                      "K"
state   real   CZIL           ij     misc        1         -     h         "CZIL"                "SFCLAYREV CZIL USED OVER LAND (-999 = NOT COMPUTED)"                  ""
