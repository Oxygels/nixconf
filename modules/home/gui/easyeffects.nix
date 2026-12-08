{
  services.easyeffects = {
    enable = true;
    preset = "mic";
    extraPresets.mic = {
      input = {
        blocklist = [ ];
        "compressor#0" = {
          attack = 20.0;
          "boost-amount" = 6.0;
          "boost-threshold" = (-72.0);
          bypass = false;
          dry = (-80.01);
          "hpf-frequency" = 10.0;
          "hpf-mode" = "Off";
          "input-gain" = 0.0;
          "input-to-link" = (-80.01);
          "input-to-sidechain" = (-80.01);
          knee = (-6.0);
          "link-to-input" = (-80.01);
          "link-to-sidechain" = (-80.01);
          "lpf-frequency" = 20000.0;
          "lpf-mode" = "Off";
          makeup = 0.0;
          mode = "Downward";
          "output-gain" = 0.0;
          ratio = 4.0;
          release = 100.0;
          "release-threshold" = (-80.01);
          sidechain = {
            lookahead = 0.0;
            mode = "Peak";
            preamp = 0.0;
            reactivity = 10.0;
            source = "Middle";
            "stereo-split-source" = "Left/Right";
            type = "Feed-forward";
          };
          "sidechain-to-input" = (-80.01);
          "sidechain-to-link" = (-80.01);
          "stereo-split" = false;
          threshold = (-12.0);
          wet = 0.0;
        };
        plugins_order = [
          "rnnoise#0"
          "compressor#0"
        ];
        "rnnoise#0" = {
          bypass = false;
          "enable-vad" = true;
          "input-gain" = 0.0;
          "model-name" = "\"\"";
          "output-gain" = 0.0;
          release = 100.0;
          "use-standard-model" = true;
          "vad-thres" = 20.0;
          wet = 0.0;
        };
      };
      output = {
        blocklist = [ ];
        "bass_enhancer#0" = {
          amount = 4.0;
          blend = 0.0;
          bypass = false;
          floor = 20.0;
          "floor-active" = false;
          harmonics = 8.5;
          "input-gain" = 0.0;
          "output-gain" = 0.0;
          scope = 100.0;
        };
        plugins_order = [
          "bass_enhancer#0"
          "crystalizer#0"
        ];
        "crystalizer#0" = {
          "adaptive-intensity" = true;
          bypass = false;
          band0 = {
            bypass = false;
            intensity = 0.0;
            mute = false;
          };
          band1 = {
            bypass = false;
            intensity = 0.0;
            mute = false;
          };
          band2 = {
            bypass = false;
            intensity = 0.0;
            mute = false;
          };
          band3 = {
            bypass = false;
            intensity = 0.0;
            mute = false;
          };
          band4 = {
            bypass = false;
            intensity = 0.0;
            mute = false;
          };
          band5 = {
            bypass = false;
            intensity = 0.0;
            mute = false;
          };
          band6 = {
            bypass = false;
            intensity = 0.0;
            mute = false;
          };
          band7 = {
            bypass = false;
            intensity = 0.0;
            mute = false;
          };
          band8 = {
            bypass = false;
            intensity = 0.0;
            mute = false;
          };
          band9 = {
            bypass = false;
            intensity = 0.0;
            mute = false;
          };
          band10 = {
            bypass = false;
            intensity = 0.0;
            mute = false;
          };
          band11 = {
            bypass = false;
            intensity = 0.0;
            mute = false;
          };
          band12 = {
            bypass = false;
            intensity = 0.0;
            mute = false;
          };
          "fixed-quantum" = false;
          "input-gain" = 0.0;
          "output-gain" = 0.0;
          oversampling = true;
          "oversampling-quality" = 5.0;
          "transition-band" = 120.0;
        };
      };
    };
  };
}
