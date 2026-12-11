////////////////////////////////////////////////////////////////////////////////
// Plaits State - Data structures and synth instance definitions
////////////////////////////////////////////////////////////////////////////////
(
~dreads = ~patchFactory.(
	// Synth instances array
	[
	// $PLAITS1
	~plaitsFactory.(
		// $PRESET_SCALARS_START
			(amDepth: 0.18, amDepthMod: 0.23, amFixedHz: 0.0, amRatio: 1.0, amRatioMod: 0.0, amRing: 0.0, amRingMod: 0.0, amWave: 0.0, cloudsSend: 0.0, decay: 0.39, decayMod: 0.39, delaySend: 0.0, distAmount: 0.0, distDrive: 0.0, droneMode: 0.0, dur: 1.0, engine: 2.0, fmMod: -0.07, harm: 0.41, harmMod: 0.0, legato: 9.0, lpgColour: 0.5, morph: 0.61, morphMod: 0.0, mul: 0.5, mute: 1.0, phaseOffset: 0.0, pitch: 20.5, pitchMod: 0.0, releaseTime: 1.0, revDamp: 0.8, revDrywet: 0.0, revFreeze: 0.0, revHp: 0.02, revTime: 1.03, reverbSend: 0.0, sendToPhones: 0.0, speed: 1.0, stereoMode: 1.0, tempo: 165.0, timbMod: 0.0, timbre: 0.7, volume: 0.67, volumeMod: 0.0),
		// $PRESET_SCALARS_END
		// $PRESET_SEQUENCES_START
		(
				// decay: Pseq([0.5, 0.3, Pseq([0.6, 0.1, 0.8] / 3)] / 1, inf).asStream,
				// div: Pseq([2], inf).asStream,
				// duration: Pseq([
				// 	0.7,
				// 	Pwrand([0.7, Rest(0.7)], [0.9, 0.1].normalizeSum),
				// 	0.7,
				// 	Pwrand([0.7, Rest(1.4)], [0.95, 0.05].normalizeSum),
				// 	0.7,
				// 	Pwrand([1.4, 0.7], [0.6, 0.4].normalizeSum),
				// 	Rest(0.7)
				// ], inf).asStream,
				// engine: Pseq(["e", "e", "e+3", "e", "e", "e+6"], inf).asStream,
				// harm: Pseq(0.5 ! 5 ++ 0.3, inf).asStream,
				// timbre: Pseq([0.0, 0.5, 0.2, 0.6, 1.0], inf).asStream,
			div: \unit,
			duration: \four_floor,
		),
		// $PRESET_SEQUENCES_END
		// $PRESET_LFO_START
			()
		// $PRESET_LFO_END
	),

	// $PLAITS2
	~plaitsFactory.(
		// $PRESET_SCALARS_START
			(amDepth: 0.0, amDepthMod: 0.0, amFixedHz: 0.0, amRatio: 1.0, amRatioMod: 0.0, amRing: 0.0, amRingMod: 0.0, amWave: 0.0, cloudsSend: 0.0, decay: 0.23, decayMod: 0.3, delaySend: 0.0, distAmount: 0.0, distDrive: 0.0, droneMode: 0.0, dur: 0.5, engine: 13.0, fmMod: 1.0, harm: 0.83, harmMod: 0.0, legato: 9.0, lpgColour: 0.5, morph: 0.64, morphMod: 0.88, mul: 0.5, mute: 0.0, phaseOffset: 0.0, pitch: 36.11, pitchMod: 0.0, releaseTime: 1.0, revDamp: 0.8, revDrywet: 0.03, revFreeze: 0.0, revHp: 0.7, revTime: 1.03, reverbSend: 0.0, sendToPhones: 0.0, speed: 1.0, stereoMode: 1.0, tempo: 165.0, timbMod: 0.43, timbre: 0.82, volume: 1.15, volumeMod: 0.0),
		// $PRESET_SCALARS_END
		// $PRESET_SEQUENCES_START
		(
				// decay: Pseq([0.5, 0.1], inf).asStream,
				// div: Pseq([1.0], inf).asStream,
				// duration: Pseq([
				// 	0.7,
				// 	Rest(0.7),
				// 	0.7,
				// 	Pwrand([Rest(0.7), 0.7], [0.5, 0.5].normalizeSum),
				// 	Rest(0.7),
				// 	Pwrand([Rest(0.7), 0.7], [0.6, 0.4].normalizeSum),
				// ], inf).asStream,
				// engine: Pseq(["e", "e", "e", "e", "e", "e+1"], inf).asStream,
				// morph: Pseq([
				// 	Pwrand([0.1, 0.5, 0.9], [0.4, 0.2, 0.2].normalizeSum),
				// 	0.1,
				// 	0.1,
				// 	0.1,
				// 	0.1,
				// 	0.05
				// ], inf).asStream,
			div: \unit,
			duration: \eucl_5_8,
		),
		// $PRESET_SEQUENCES_END
		// $PRESET_LFO_START
			()
		// $PRESET_LFO_END
	),

	// $PLAITS3
	~plaitsFactory.(
		// $PRESET_SCALARS_START
			(amDepth: 0.0, amDepthMod: 0.0, amFixedHz: 0.0, amRatio: 1.0, amRatioMod: 0.0, amRing: 0.0, amRingMod: 0.0, amWave: 0.0, cloudsSend: 0.06, decay: 0.23, decayMod: 0.3, delaySend: 0.0, distAmount: 0.0, distDrive: 0.0, droneMode: 0.0, dur: 0.5, engine: 14.0, fmMod: -0.07, harm: 0.54, harmMod: 0.0, legato: 9.0, lpgColour: 0.5, morph: 0.23, morphMod: 0.0, mul: 0.5, mute: 0.0, phaseOffset: 0.0, pitch: 49.0, pitchMod: 0.0, releaseTime: 1.0, revDamp: 0.8, revDrywet: 0.0, revFreeze: 0.0, revHp: 0.0, revTime: 0.71, reverbSend: 0.0, sendToPhones: 0.0, speed: 1.0, stereoMode: 1.0, tempo: 165.0, timbMod: 0.0, timbre: 0.7, volume: 1.04, volumeMod: 0.0),
		// $PRESET_SCALARS_END
		// $PRESET_SEQUENCES_START
		(
				// div: Pseq([0.25], inf).asStream,
				// duration: Pseq([
				// 	0.7,
				// 	Rest(0.7),
				// 	Rest(0.7),
				// 	Pwrand([Rest(1.4), 0.7], [0.5, 0.5].normalizeSum),
				// ], inf).asStream,
				// engine: Pseq(["e", "e", "e", "e", "e", "e+9"], inf).asStream,
			div: \unit,
			duration: \eucl_3_8,
		),
		// $PRESET_SEQUENCES_END
		// $PRESET_LFO_START
			()
		// $PRESET_LFO_END
	)
	],
	// Samples array
	[
		// $SAMPLE1
		~sampleFactory.(
			// $PRESET_SAMPLE_SCALARS_START
			(atk: 0.0, bankName: 'HATS', cloudsSend: 0.0, decay: 0.5, delaySend: 0.47, distAmount: 0.15, distDrive: 0.0, dur: 0.5, legato: 0.7, mul: 1.0, mute: 0.0, panDur: 0.5, phaseOffset: 0.5, rate: 1.92, rateMod: 0.59, revDamp: 0.8, revDrywet: 0.25, revFreeze: 0.0, revHp: 0.7, revTime: 0.3, reverbSend: 0.2, speed: 1.0, startPos: 0.0, tempo: 165.0, variant: 0.0, volume: 1.15, volumeMod: 0.0),
			// $PRESET_SAMPLE_SCALARS_END
			// $PRESET_SAMPLE_SEQUENCES_START
			(
			div: \unit,
			rate: \unit,
			mul: \unit,
			duration: \eucl_5_8,
			decay: \sine,
			),
			// $PRESET_SAMPLE_SEQUENCES_END
			// $PRESET_SAMPLE_LFO_START
			()
			// $PRESET_SAMPLE_LFO_END
		),

		// $SAMPLE2
		~sampleFactory.(
			// $PRESET_SAMPLE_SCALARS_START
			(atk: 0.5, bankName: 'RIMS', cloudsSend: 0.0, decay: 0.5, delaySend: 0.0, distAmount: 0.0, distDrive: 0.0, dur: 0.25, legato: 0.7, mul: 1.0, mute: 0.0, panDur: 0.14, phaseOffset: 0.0, rate: 1.0, rateMod: 0.0, revDamp: 0.8, revDrywet: 0.01, revFreeze: 0.0, revHp: 0.7, revTime: 0.3, reverbSend: 0.0, speed: 1.0, startPos: 0.0, tempo: 165.0, variant: 0.0, volume: 1.55, volumeMod: 0.0),
			// $PRESET_SAMPLE_SCALARS_END
			// $PRESET_SAMPLE_SEQUENCES_START
			(
			div: \unit,
			rate: \unit,
			mul: \unit,
			duration: \eucl_5_16,
			),
			// $PRESET_SAMPLE_SEQUENCES_END
			// $PRESET_SAMPLE_LFO_START
			()
			// $PRESET_SAMPLE_LFO_END
		),

		// $SAMPLE3
		~sampleFactory.(
			// $PRESET_SAMPLE_SCALARS_START
			(atk: 0.04, bankName: 'Breath', cloudsSend: 0.0, decay: 0.75, delaySend: 0.0, distAmount: 0.0, distDrive: 0.0, dur: 1.0, legato: 0.7, mul: 1.0, mute: 0.0, panDur: 0.5, phaseOffset: 0.0, rate: 3.18, rateMod: 0.0, revDamp: 0.8, revDrywet: 0.25, revFreeze: 0.0, revHp: 0.7, revTime: 0.3, reverbSend: 0.0, speed: 1.0, startPos: 0.0, tempo: 165.0, variant: 0.0, volume: 1.43, volumeMod: 0.0),
			// $PRESET_SAMPLE_SCALARS_END
			// $PRESET_SAMPLE_SEQUENCES_START
			(
			div: \unit,
			rate: \unit,
			mul: \unit,
			duration: \unit,
			),
			// $PRESET_SAMPLE_SEQUENCES_END
			// $PRESET_SAMPLE_LFO_START
			()
			// $PRESET_SAMPLE_LFO_END
		)
	],
	// Global FX settings
	// $PRESET_FX_START
(
	clouds: (blend: 0.5, density: 0.7, feedback: 0.0, freeze: 0.0, inGain: 1.0, lofi: 0.0, mix: 1.0, mode: 3.0, pitch: 0.5, position: 0.5, reverb: 0.0, size: 0.5, spread: 0.5, texture: 0.5, volume: 1.0),
	delay: (feedback: 0.4, filterFreq: 6000.0, spread: 1.5, time: 0.25),
	reverb: (damp: 0.2, diffuse: 0.63, freeze: 0.0, hp: 0.3, time: 0.2)
),
	// $PRESET_FX_END
);

~states = Pseq([\a, \b, \c, \d], inf).asStream;
~state = ~states.next;
~playCount = 0;

~tempoClock.tempo = ~dreads.synths[0].tempo/60;

// $LFO_SOURCES_START
~dreads.lfoSources = (
	lfo1: (freq: 0.2), // plaits 0 timbre
	lfo2: (freq: 0.2667), // plaits 0 morph
	lfo3: (freq: 0.72746115922928), // plaits 0 decay
	lfo6: (freq: 0.2), // plaits 0 harm
	lfo7: (freq: 0.2667), // plaits 1 timbre
	lfo8: (freq: 0.0667), // plaits 1 morph
	lfo11: (freq: 0.2), // plaits 1 volume
	lfo12: (freq: 0.2667), // plaits 1 harm
	lfo13: (freq: 0.0667), // plaits 2 timbre
);
~base = 0.82400000095367;
// $LFO_SOURCES_END

~applyPatch.();
)