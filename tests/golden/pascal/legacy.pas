unit Legacy;

interface

type
  /// Base object.
  TBase = object
    X: Integer; ///< x
    constructor Init(AX: Integer);
    procedure Show; virtual; ///< shows
  end;

  /// Derived object.
  TDerived = object(TBase)
  private
    Y: Integer; ///< y
  public
    procedure Show; virtual;
  end;

  /// Packed object, upper case.
  TPackedObj = PACKED OBJECT
    Z: INTEGER; ///< z
  END;

  TNotObject = procedure of object; ///< a method pointer, not an object type

  /// Variant record.
  TVariant = record
    Kind: Byte; ///< kind
    case Integer of
      0: (I: Integer); ///< as integer
      1: (D: Double; E: Integer); ///< as double
  end;

  /// Variant record with a tag field.
  TTagged = record
    A: Integer; ///< a
    case Tag: Byte of
      0: (B: Integer); ///< b
  end;

implementation

constructor TBase.Init(AX: Integer);
begin
  X := AX;
end;

procedure TBase.Show;
begin
end;

procedure TDerived.Show;
begin
end;

end.
