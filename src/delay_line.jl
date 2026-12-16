# ---- Layout helper -----------------------------------------------------

"""
    delay_line_length(dt_ps; sheet_inductance_pH_sq, dielectric_nm, eps_r)
        -> (length_um, ps_per_mm, v_over_c, Z0_ohm_per_um_width)

Physical length of kinetic-inductance microstrip needed to realise a delay of
`dt_ps`, from `v = √(d / (L_s·ε₀·ε_r))` — the line width cancels out of the
phase velocity and appears only in the impedance.

Defaults are the NbTiN value measured for kinetic-inductance travelling-wave
amplifiers (8.5 pH/sq) with a 50 nm dielectric, giving ~78 ps/mm.

Reported sheet inductances span roughly 3–30 pH/sq: 3 pH/sq for a planarized
NbN foundry layer, 8 for Mo₂N, 8.5 for NbN HKIL and NbTiN, tens for 40 nm MgB₂.
Earlier back-of-envelope figures of 50–1000 pH/sq were 3–10× optimistic and
would understate every meander by the same factor.

Consequences worth remembering: a full 100 ps period is 1.3–1.8 mm of line, an
`R = 1` stencil costs 1.0–5.0 mm per site per channel, and fitting `C = 24`
channels needs a lattice pitch of ~500 µm.
"""
function delay_line_length(dt_ps::Real; sheet_inductance_pH_sq::Real = 8.5,
                           dielectric_nm::Real = 50.0, eps_r::Real = 4.0,
                           width_um::Real = 1.0)
    ε0 = 8.8541878128e-12
    Ls = sheet_inductance_pH_sq * 1e-12
    d  = dielectric_nm * 1e-9
    v  = sqrt(d / (Ls * ε0 * eps_r))                     # m/s
    return (length_um   = dt_ps * 1e-12 * v * 1e6,
            ps_per_mm   = 1e12 / (v * 1e3),
            v_over_c    = v / 299792458.0,
            Z0_ohm      = sqrt(Ls * d / (ε0 * eps_r)) / (width_um * 1e-6))
end
