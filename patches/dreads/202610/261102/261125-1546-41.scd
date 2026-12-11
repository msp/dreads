////////////////////////////////////////////////////////////////////////////////
// FM Patch Preview Preset
// PLAITS1 configured for clean FM auditioning — load this, then run fm-patches.scd
////////////////////////////////////////////////////////////////////////////////
(
~p1cycle = 32 * 8000  ;   // PLAITS1 stumble period in steps; PLAITS1's div and PLAITS2's harm window both derive from this


~dreads = ~patchFactory.(
	// Synth instances array
	[
		// $PLAITS1
		~plaitsFactory.(
			// $PRESET_SCALARS_START
			(amDepth: 0.0, amDepthMod: 0.0, amFixedHz: 0.0, amRatio: 1.0, amRatioMod: 0.0, amRing: 0.0, amRingMod: 0.0, amWave: 0.0, cloudsSend: 0.0, decay: 0.61, decayMod: 0.0, delaySend: 0.0, distAmount: 0.0, distDrive: 0.0, droneMode: 0.0, dur: 0.5, engine: 13.0, fmMod: 0.55, harm: 0.35, harmMod: 0.0, legato: 1.14, lpgColour: 0.5, morph: 0.69, morphMod: 0.39, mul: 0.5, mute: 0.0, phaseOffset: 0.0, pitch: 30.0, pitchMod: 0.0, releaseTime: 1.0, revDamp: 0.88, revDrywet: 0.0, revFreeze: 0.0, revHp: 0.83, revTime: 0.82, reverbSend: 0.06, sendToPhones: 0.0, speed: 1.0, stereoMode: 0.0, tempo: 85.0, timbMod: 0.03, timbre: 0.21, volume: 1.4, volumeMod: 0.0),
			// $PRESET_SCALARS_END
			// $PRESET_SEQUENCES_START
			(
				// duration: \kik_half_time,
				duration: Pseq([Rest(0.5), 0.75, 1.0, 0.5, Rest(0.5), 1.0, Rest(0.75), 0.25, 0.75, Rest(1.0), 0.25, 0.5, 0.25, 1.0], inf).asStream,

				// duration: Pseq([Rest(0.5), 0.75, 1.0, 0.5, Rest(0.5), 1.0, Rest(0.75), 0.25, 0.75, Rest(1.0), 0.25, 0.5, 0.25, 1.0], inf).asStream,

				// duration: Pseq([
				// Pwrand([Rest(1/4), 1/4], [0.1, 0.9].normalizeSum),
				// Rest(1/2),
				// 1/2,
				// Rest(1/4),
				// // Rest(1/4),
				// Pwrand([Rest(1/4), 1/4], [0.8, 0.2].normalizeSum),
				// Pwrand([Rest(1/4), 1/4], [0.9, 0.1].normalizeSum),
				// ] , inf).asStream,
				div: Pfunc {
					var i = (~dreads.synths[0].divStep ? -1) + 1;
					var shift;
					~dreads.synths[0].divStep = i;
					if (i % ~p1cycle == (~p1cycle - 1)) {
						// Halving a step adds one step-length; which step the stumble lands on rotates through
						// dense_burst [¼,¼,¼,¼,1], so match followers' nudge to it (a fixed value drifts every
						// 5th stumble, when the stumble hits the 1-beat rest). Mirrors dense_burst's lengths.
						shift = [1/4, 1/4, 1/4, 1/4, 1].wrapAt(i);
						~dreads.samples[1].nudgeOffset = shift;   // clap shifts with PLAITS1
						// ~dreads.synths[1].nudgeOffset = shift;    // PLAITS2 shifts with PLAITS1
						// 1/2
						1 // make 1/2 to shift
					} { 1 };
				}.asStream,
				delaySend: \gate_every8,
				cloudsSend: \gate_prob20,
				revDrywet: \sweep_slow,
				harm: \hold,
				pitch: \hold,
				morph: \hold,
				timbre: \hold,
				distAmount: \gate_every4,
			),
			// $PRESET_SEQUENCES_END
			// $PRESET_LFO_START
			()
			// $PRESET_LFO_END
		),

		// $PLAITS2
		~plaitsFactory.(
			// $PRESET_SCALARS_START
			(amDepth: 0.0, amDepthMod: 0.0, amFixedHz: 0.0, amRatio: 1.0, amRatioMod: 0.0, amRing: 0.0, amRingMod: 0.0, amWave: 0.0, cloudsSend: 0.0, decay: 0.19, decayMod: 0.0, delaySend: 0.19, distAmount: 0.08, distDrive: 0.0, droneMode: 0.0, dur: 8.0, engine: 19.0, fmMod: -0.02, harm: 0.12, harmMod: 0.0, legato: 15.0, lpgColour: 0.5, morph: 0.15, morphMod: 0.69, mul: 0.5, mute: 0.0, phaseOffset: 1.0, pitch: 28.33, pitchMod: 0.0, releaseTime: 1.0, revDamp: 0.58, revDrywet: 0.46, revFreeze: 0.0, revHp: 0.64, revTime: 0.94, reverbSend: 0.0, sendToPhones: 0.0, speed: 1.0, stereoMode: 1.0, tempo: 85.0, timbMod: 0.63, timbre: 0.7, volume: 1.17, volumeMod: 0.1),
			// $PRESET_SCALARS_END
			// $PRESET_SEQUENCES_START
			(
				// duration: \offbeat,
				pitch: Pseq([~chords[\minor7]], inf).asStream,
				delaySend: Pseq([1] ++ (0 ! 9), inf).asStream,
				// harm: Pfunc { if ((~dreads.synths[0].divStep ? 0) % ~p1cycle >= (~p1cycle - 4)) { 0.87 } { 0.64 } }.asStream,
				// mul: Pfunc { if ((~dreads.synths[0].divStep ? 0) % ~p1cycle >= (~p1cycle - 4)) { 0.3 } { 0.5 } }.asStream,
				revHp: \sine,
				revDrywet: \hold,
				div: Pseq([1/8], inf).asStream,
				duration: \unit,
			),
			// $PRESET_SEQUENCES_END
			// $PRESET_LFO_START
			()
			// $PRESET_LFO_END
		),

		// $PLAITS3
		~plaitsFactory.(
			// $PRESET_SCALARS_START
			(amDepth: 0.07, amDepthMod: 0.0, amFixedHz: 0.0, amRatio: 1.0, amRatioMod: 0.47, amRing: 0.07, amRingMod: 0.0, amWave: 2.0, cloudsSend: 0.42, decay: 0.8, decayMod: 0.93, delaySend: 0.0, distAmount: 0.09, distDrive: 0.1, droneMode: 0.0, dur: 16.0, engine: 0.0, fmMod: 0.01, harm: 0.05, harmMod: 0.0, legato: 2.61, lpgColour: 0.72, morph: 0.69, morphMod: 0.0, mul: 0.5, mute: 0.0, phaseOffset: 1.0, pitch: 56.0, pitchMod: 0.0, releaseTime: 1.0, revDamp: 0.12, revDrywet: 0.26, revFreeze: 0.0, revHp: 0.2, revTime: 0.74, reverbSend: 0.69, sendToPhones: 0.0, speed: 0.25, stereoMode: 1.0, tempo: 85.0, timbMod: 0.0, timbre: 0.27, volume: 0.45, volumeMod: 0.0),
			// $PRESET_SCALARS_END
			// $PRESET_SEQUENCES_START
			(
				// div: Pxrand([1/8, 1/4, 1, 2, 4], inf).asStream,
				div: Pwrand([1/4, 1, 2], [0.5, 0.3, 0.2].normalizeSum, inf).asStream,
				// div: Pseq((1 ! 31) ++ [1/2] ++ (1 ! 31) ++ [1/4], inf).asStream,
				// duration: \offbeat,
				// div: Pseq([1/4], inf).asStream,
				pitch: Pseq([12, -12, -3, -3, -5, 3, 12, 7, 0, -5, 3, 7, 5, 3], inf).asStream,
				delaySend: \hold,
				revDrywet: \sine_slow,
				decay: \hold,
				revTime: \hold,
				lpgColour: Pseq([0.2, 0.93, 0.44, 0.93, 0.06, 0.4, 0.26, 0.72, 0.86, 0.26, 1.0, 0.2, 0.49, 0.59], inf).asStream,
				duration: \unit,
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
			(atk: 0.0, bankName: 'HATS', cloudsSend: 0.12, decay: 0.07, delaySend: 0.35, distAmount: 0.15, distDrive: 0.27, dur: 1.5, legato: 0.7, mul: 1.0, mute: 0.0, panDur: 0.01, phaseOffset: -0.25, rate: 4.25, rateMod: 0.0, revDamp: 0.8, revDrywet: 0.36, revFreeze: 0.0, revHp: 0.53, revTime: 0.31, reverbSend: 0.16, speed: 1.0, startPos: 0.0, tempo: 85.0, variant: 3.0, volume: 0.74, volumeMod: 1.0),
			// $PRESET_SAMPLE_SCALARS_END
			// $PRESET_SAMPLE_SEQUENCES_START
			(
				// div: Pseq((2 ! 6) ++ (1/2 ! 3) ++ (1 ! 6) ++ [4], inf).asStream,
				rate: \hold,
				mul: \unit,
				duration: \tresillo,
				startPos: \hold,
				distAmount: \hold,
				decay: \hold,
				revDrywet: \sweep_slow,
				div: \unit,
			),
			// $PRESET_SAMPLE_SEQUENCES_END
			// $PRESET_SAMPLE_LFO_START
			()
			// $PRESET_SAMPLE_LFO_END
		),

		// $SAMPLE2
		~sampleFactory.(
			// $PRESET_SAMPLE_SCALARS_START
			(atk: 0.0, bankName: 'CLAPS', cloudsSend: 0.0, decay: 0.06, delaySend: 0.03, distAmount: 0.0, distDrive: 0.24, dur: 3.0, legato: 4.34, mul: 2.0, mute: 0.0, panDur: 0.06, phaseOffset: 0.5, rate: 2.54, rateMod: 0.0, revDamp: 0.38, revDrywet: 0.17, revFreeze: 0.0, revHp: 0.0, revTime: 0.14, reverbSend: 0.73, speed: 0.25, startPos: 0.0, tempo: 85.0, variant: 0.0, volume: 0.93, volumeMod: 0.0),
			// $PRESET_SAMPLE_SCALARS_END
			// $PRESET_SAMPLE_SEQUENCES_START
			(
				// div: Pseq((1 ! 23) ++ [1/4], inf).asStream,
				rate: \hold,
				// mul: \unit,
				// duration: \offbeat,
				duration: Pseq([0.25, 1.0, 1.0, 0.5, 0.5, 0.5, 0.5, 1.0, 0.75], inf).asStream,

				// duration: Pseq([0.25, 1.0, 1.0, 0.5, 0.5, 0.5, 0.5, 1.0, 0.75], inf).asStream,

				// duration: Pseq([0.25, 1.0, 1.0, 0.5, 0.5, 0.5, 0.5, 1.0, 0.75], inf).asStream,

				// duration: Pseq([0.25, 1.0, 1.0, 0.5, 0.5, 0.5, 0.5, 1.0, 0.75], inf).asStream,

				// duration: Pseq([0.25, 1.0, 1.0, 0.5, 0.5, 0.5, 0.5, 1.0, 0.75], inf).asStream,

				// duration: Pseq([0.25, 1.0, 1.0, 0.5, 0.5, 0.5, 0.5, 1.0, 0.75], inf).asStream,

				// duration: Pseq([
				// Pseq([Rest(1), 1], 31),
				// Pseq([1, 1], 1),
				// Pseq([Rest(1), Rest(1)], 1)
				// ], inf).asStream,
				div: Pseq((1 ! 8), inf).asStream,
				decay: \hold,
				distAmount: \hold,
				delaySend: \hold,
				mul: \unit,
			),
			// $PRESET_SAMPLE_SEQUENCES_END
			// $PRESET_SAMPLE_LFO_START
			()
			// $PRESET_SAMPLE_LFO_END
		),

		// $SAMPLE3
		~sampleFactory.(
			// $PRESET_SAMPLE_SCALARS_START
			(atk: 0.02, bankName: 'msp-iris-hits', cloudsSend: 0.14, decay: 0.46, delaySend: 0.15, distAmount: 0.21, distDrive: 0.11, dur: 1.0, legato: 5.41, mul: 1.0, mute: 0.0, panDur: 0.01, phaseOffset: 0.0, rate: 3.68, rateMod: 0.82, revDamp: 0.46, revDrywet: 0.37, revFreeze: 0.0, revHp: 0.82, revTime: 0.38, reverbSend: 0.28, speed: 1.0, startPos: 0.0, tempo: 85.0, variant: 2.0, volume: 0.78, volumeMod: 0.13),
			// $PRESET_SAMPLE_SCALARS_END
			// $PRESET_SAMPLE_SEQUENCES_START
			(
				div: Pseq((1 ! 15) ++ [1/2], inf).asStream,
				rate: \hold,
				mul: \unit,
				duration: Pseq([1.0, 1.0, Rest(0.5), 0.5, Rest(0.5), Rest(0.25), 1.0, Rest(0.75)], inf).asStream,

				// duration: Pseq([1.0, 1.0, Rest(0.5), 0.5, Rest(0.5), Rest(0.25), 1.0, Rest(0.75)], inf).asStream,

				// duration: Pseq([1.0, 1.0, Rest(0.5), 0.5, Rest(0.5), Rest(0.25), 1.0, Rest(0.75)], inf).asStream,
				delaySend: \gate_every5,
				variant: Prand((0..10), inf).asStream,
				decay: \hold,
				startPos: Pseq([0.69, 0.79, 0.79, 0.77, 0.11, 0.06, 0.62, 0.61, 0.41, 0.86, 0.02, 0.29], inf).asStream,

				// startPos: Pseq([0.69, 0.79, 0.79, 0.77, 0.11, 0.06, 0.62, 0.61, 0.41, 0.86, 0.02, 0.29], inf).asStream,

				// startPos: Pseq([0.69, 0.79, 0.79, 0.77, 0.11, 0.06, 0.62, 0.61, 0.41, 0.86, 0.02, 0.29], inf).asStream,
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
	clouds: (blend: 0.26, density: 0.93, feedback: 0.41, freeze: 0.0, inGain: 1.0, lofi: 0.0, mix: 1.0, mode: 3.0, pitch: 1.92, position: 0.69, reverb: 0.55, size: 0.27, spread: 0.5, texture: 0.59, volume: 0.73),
	delay: (feedback: 0.62, filterFreq: 3799.41, spread: 1.5, time: 0.71),
	reverb: (damp: 0.86, diffuse: 0.44, freeze: 0.0, hp: 0.3, time: 0.52)
),
	// $PRESET_FX_END
);

~states = Pseq([\a, \b, \c, \d], inf).asStream;
~state = ~states.next;
~playCount = 0;
~tempoClock.tempo = ~dreads.synths[0].tempo/60;


// ~drones[0].set(\volumeMod, 0.0);
// ~drones[0].set(\pitchMod, 0.6);


// ~dreads.samples[0].volume = 0.9;
// ~dreads.samples[0][\volumeMod] = 0.9;
// ~dreads.samples[0][\rateMod] = 0.9;
//
// ~dreads.synths[0][\volume] = 0.8;
// ~dreads.synths[0].volume = 0.3;


// $LFO_SOURCES_START
~dreads.lfoSources = (
	lfo1: (freq: 1.2, shape: 2), // plaits 0 timbre
	lfo2: (freq: 1.56, shape: 4), // plaits 0 morph
	lfo3: (freq: 0.16666666666667), // plaits 0 decay
	lfo4: (freq: 1.2, shape: 3), // plaits 0 pitch
	lfo5: (freq: 1.2), // plaits 0 volume
	lfo6: (freq: 1.0), // plaits 0 harm
	lfo7: (freq: 3.6091804504395), // plaits 1 timbre
	lfo8: (freq: 0.16666666666667), // plaits 1 morph
	lfo11: (freq: 2.8699998855591, shape: 1), // plaits 1 volume
	lfo13: (freq: 0.54736096858978, shape: 4), // plaits 2 timbre
	lfo14: (freq: 2.795024305582, shape: 2, base: true), // plaits 2 morph
	lfo15: (freq: 0.35145316720009, shape: 4), // plaits 2 decay
	lfo16: (freq: 0.80614084005356, shape: 3, base: true), // plaits 2 pitch
	lfo17: (freq: 0.72401012778282), // plaits 2 volume
	lfo18: (freq: 0.18131937384605, shape: 3), // plaits 2 harm
	lfo19: (freq: 1.2999999523163, shape: 1), // sample 0 rate
	lfo20: (freq: 1.479759812355), // sample 0 volume
	lfo21: (freq: 0.49073496460915, shape: 4, base: true), // sample 1 rate
	lfo22: (freq: 0.019999999552965), // sample 1 volume
	lfo23: (freq: 0.050000000745058), // sample 2 rate
	lfo24: (freq: 3.8579493165016, base: true), // sample 2 volume
	lfo27: (freq: 0.96522576212883, shape: 4), // plaits 2 amRing
	lfo30: (freq: 3.6907457709312, base: true), // plaits 2 amDepth
	lfo33: (freq: 1.0152592360973), // plaits 2 amRatio
);
~base = 1.2;
// $LFO_SOURCES_END

// ~base = 0.5;
// ~dreads.lfoSources[\lfo1].freq = ~base + 0.04;
// ~dreads.lfoSources[\lfo4].freq = ~base + 0.03;
// ~dreads.lfoSources[\lfo5].freq = ~base;
// ~dreads.lfoSources[\lfo5].freq = ~base/5;

~applyPatch.();
)

