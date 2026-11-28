UNIT Uppercase;

{ Keywords in upper case: DelphiAST keeps the token as written (RECORD), see the issue
  "Inaccurate parsing of Pascal Records". }

INTERFACE

TYPE
  TNoiseKind = (nkWhite, nkPink);

  {** \defgroup waveform Waveform Settings
      Properties of the generated waveform.}
  {** Record of audio waveform characteristics.

      \ingroup waveform }
	TMixSnapshot = RECORD
    Enabled    : ARRAY[TNoiseKind] OF BOOLEAN; ///< Acts like a property. \ingroup waveform
		Amplitude  : DOUBLE;  ///< The amplitude \ingroup waveform
		RecordFile : STRING;  ///< Fully qualified target \ingroup waveform
	END;

  /// Packed record.
  TPacked = PACKED RECORD
    A: INTEGER; ///< first
    B: INTEGER; ///< second
  END;

  /// Record helper.
  TPackedHelper = RECORD HELPER FOR TPacked
    PROCEDURE Show; ///< shows
  END;

IMPLEMENTATION

PROCEDURE TPackedHelper.Show;
BEGIN
END;

END.
