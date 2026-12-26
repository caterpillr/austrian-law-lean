/-!
# Ausgang der erneuten Versteigerung im Grundverkehr

Gemeinsamer Ergebnistyp der Module `Zwangsversteigerung` zu den Grundverkehrsgesetzen. Wann welcher Ausgang eintritt,
regelt jedes Gesetz selbst und steht in seinem Modul.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Grundlagen.GrundverkehrNeutermin

/-- Was aus dem neuen Versteigerungstermin wird. -/
inductive Neutermin where
  /-- Die neue Versteigerung findet mit Bietern und Angeboten statt. -/
  | versteigerung
  /-- Der Zuschlag an die meistbietende Person des ersten Termins ist für wirksam zu erklären. -/
  | zuschlagErstenWirksam
  /-- Wie `zuschlagErstenWirksam`, aber nur auf Antrag dieser Person. -/
  | zuschlagErstenNurAufAntrag
  /-- Der Text lässt offen, was gilt. -/
  | offen
  deriving DecidableEq, Repr

end AustrianLawLean.Grundlagen.GrundverkehrNeutermin
