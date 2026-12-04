const TRANSLATIONS = {
	"master_locale": "en",
	"en": {
		"AUP_MOD_BRIEF": {
			"string": "Aftermarket flight-assist upgrade packages for stock autopilots."
		},
		"AUP_MOD_DESCRIPTION": {
			"string": "Independent engineers and hobbyists on local trade boards publish retrofit packages for MLF, MA-337 and NDCI autopilots. Each package adds flight-assist systems missing from the factory configuration, extending the service life of older hardware.\n\nRequires HevLib 1.17.8 or newer."
		},
		"AUP_SLOT_ASSIST": {
			"string": "Autopilot upgrade package"
		},
		"AUP_ASSIST_MODULE": {
			"string": "Autopilot upgrade package"
		},
		"AUP_ASSIST_MLF": {
			"string": "MLF autopilot upgrade package"
		},
		"AUP_ASSIST_MA337": {
			"string": "MA-337 autopilot upgrade package"
		},
		"AUP_ASSIST_NDCI": {
			"string": "NDCI autopilot upgrade package"
		},
		"AUP_ASSIST_MLF_DESC": {
			"string": "A custom firmware and daughterboard retrofit shared by g_kovacs on the Enceladus Maintenance Exchange for the MLF autopilot. Supplements the unit's fixed control logic with adaptive angular thrust estimation, rotational thrust computation and a fly-by-wire interface. Retains the original controller while compensating for shifting cargo mass and thruster wear."
		},
		"AUP_ASSIST_MA337_DESC": {
			"string": "An aftermarket interface patch released by k_takahashi via comp.sys.avionics for Mitsudaya-Starbus MA-337 units. Bridges rotational thrust computation and fly-by-wire inputs into the controller's existing adaptive network, routing manual pilot commands through computed thruster allocation. Retains stock navigation and HUD displays; adds no sensors or autonomous flight modes."
		},
		"AUP_ASSIST_NDCI_DESC": {
			"string": "An unofficial firmware flash posted by m_sokolov on Kronian Surplus & Salvage for demilitarized NDCI controllers. Adds antipodal reaction limiting and adaptive angular thrust estimation to reduce opposing thruster waste and compensate for shifting mass or degraded drives. Leaves stock rotational logic, fly-by-wire controls and tactical displays unmodified. Does not restore military autonomy."
		},
		"AUP_ASSIST_MODULE_DESC": {
			"string": "An aftermarket flight-control retrofit. Adds flight-assist functions missing from the host autopilot while retaining its original controller and display interfaces. Model-specific; cannot operate standalone."
		},
		"AUP_ASSIST_MLF_SPECS": {
			"string": "Developer: g_kovacs (Enceladus Maintenance Exchange)\nCompatibility: MLF Autopilot\nAdded systems:\nAdaptive Angular Thrust\nRotational Thrust Computation\nFly-By-Wire"
		},
		"AUP_ASSIST_MA337_SPECS": {
			"string": "Developer: k_takahashi (comp.sys.avionics)\nCompatibility: MA-337 Autopilot\nAdded systems:\nRotational Thrust Computation\nFly-By-Wire"
		},
		"AUP_ASSIST_NDCI_SPECS": {
			"string": "Developer: m_sokolov (Kronian Surplus & Salvage)\nCompatibility: NDCI Autopilot\nAdded systems:\nAntipodal Reaction Limiter\nAdaptive Angular Thrust"
		},
		"AUP_ASSIST_MODULE_SPECS": {
			"string": "Developer: Independent contributors\nType: Autopilot retrofit package\nCompatibility: Model-specific\nStandalone operation: Not supported"
		},
		"AUP_ASSIST_MODULE_MANUAL": {
			"string": "Adds missing flight assists:\nAAT: Adaptive Angular Thrust\nRTC: Rotational Thrust Computation\nFBW: Fly-By-Wire\nARL: Antipodal Reaction Limiter"
		}
	}
}
