import AustrianLawLean.KtnMSchG.Finanzierung
import AustrianLawLean.NOeMSchG.Foerderung
import AustrianLawLean.NOeMSchG.Foerderung2027
import AustrianLawLean.NOeMSchG.Statut
import AustrianLawLean.OoeMSchG.Foerderung
import AustrianLawLean.TirMSchG.Foerderung

/-!
# Fragen: Förderung, Gemeindebeiträge und Aufnahme an Musikschulen (Kärnten, Niederösterreich, Oberösterreich, Tirol)

Beispielfragen an die Module `KtnMSchG.Finanzierung`, `NOeMSchG.Foerderung`, `NOeMSchG.Foerderung2027`, `NOeMSchG.Statut`,
`OoeMSchG.Foerderung` und `TirMSchG.Foerderung`. Die Antwort beginnt mit Ja, Nein oder Offen und nennt die Annahmen; sie gilt im Modell und
für die am 26. Dezember 2026 kundgemachten Fassungen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.MusikschulenFoerderung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Frage (Niederösterreich): Bekommt eine Musikschule mit 90 Wochenstunden im Förderjahr 2026 eine Basisförderung?
    Antwort: Nein. Die Stufe bis 100 Wochenstunden ist seit 2009 entfallen. -/
def noeBasisFrage : Option Nat := AustrianLawLean.NOeMSchG.Foerderung.basisfoerderungCent 2026 true 900

example : noeBasisFrage = some 0 := by decide

/-- Frage (Niederösterreich): Fördert das Land im Herbst 2027 den Einzelunterricht im Hauptfach für jemanden, der am 30. Oktober 2027 bereits 25
    ist?
    Antwort: Nein. Der Hauptfachunterricht wird nur bis zum vollendeten 24. Lebensjahr gefördert; Gruppenunterricht kann gefördert werden, wenn
    die meisten Teilnehmenden noch nicht 24 sind. -/
def noeAlterFrage : Option Wertung :=
  AustrianLawLean.NOeMSchG.Foerderung2027.hauptfachGefoerdert ⟨2002, 3, 1⟩ ⟨2027, 10, 1⟩

example : noeAlterFrage = some .nein := by decide +kernel

/-- Frage (Niederösterreich): Unsere Gemeindemusikschule stand am 30. Oktober 2026 mit 120 Wochenstunden im Musikschulplan. Bekommt sie 2027
    noch 80 % der Förderung von 2026?
    Antwort: Ja, so steht es in den Übergangsbestimmungen (§ 15 Abs 7), wenn die Schule nicht schon 2005 mit 80 bis 99,9 Wochenstunden angeführt
    war (dafür gilt auch Abs 5). -/
def noeUebergangFrage : AustrianLawLean.NOeMSchG.Foerderung2027.Uebergang :=
  AustrianLawLean.NOeMSchG.Foerderung2027.uebergang 2027 1200 false false true 1000000

example : noeUebergangFrage = .genau 800000 := by decide +kernel

/-- Frage (Niederösterreich): Ist mein Musikschulstatut genehmigt, wenn die Landesregierung acht Wochen lang nichts sagt?
    Antwort: Ja, wenn die Frist abgelaufen ist (im Beispiel: vorgelegt am 4. Jänner 2027, am 2. März 2027 genehmigt). Bei Schulen mit
    Öffentlichkeitsrecht gibt es keine Genehmigung, nur die Kenntnisnahme. -/
def noeStatutFrage : AustrianLawLean.NOeMSchG.Statut.Genehmigung :=
  AustrianLawLean.NOeMSchG.Statut.genehmigung false ⟨2027, 1, 4⟩ none ⟨2027, 3, 2⟩

example : noeStatutFrage = .genehmigt := by decide +kernel

/-- Frage (Niederösterreich): Kann ich mein Kind während des Schuljahres von der Musikschule einer Gemeinde oder eines Gemeindeverbands abmelden, weil es keine Lust mehr hat?
    Antwort: Offen. Es kommt darauf an, ob der Grund ähnlich schwer wiegt wie Krankheit oder Wohnsitzwechsel; das entscheidet der Einzelfall.
    Steht fest, dass er es nicht tut, ist die Abmeldung unzulässig. -/
def noeAbmeldungFrage (aehnlichSchwer : Wertung) : AustrianLawLean.NOeMSchG.Statut.Abmeldung :=
  AustrianLawLean.NOeMSchG.Statut.abmeldungImSchuljahr true false false aehnlichSchwer

example : noeAbmeldungFrage .offen = .offen ∧ noeAbmeldungFrage .nein = .unzulaessig := by decide

/-- Frage (Kärnten): Muss ich als Schüler aus einem anderen Bundesland an einer Musikschule des Landes einen Beitrag zum Sachaufwand zahlen, um aufgenommen zu werden?
    Antwort: Ja, außer er wird Ihnen erlassen; wird er ermäßigt, ist der ermäßigte Betrag zu zahlen. Ohne Zahlung und ohne Erlass wird ein solcher
    Schüler nicht aufgenommen. -/
def ktnBeitragFrage : Option Wertung :=
  AustrianLawLean.KtnMSchG.Finanzierung.aufnahme ⟨2026, 12, 26⟩ .ja true true false false

example : ktnBeitragFrage = some .nein := by decide +kernel

/-- Frage (Kärnten): Ich besuche eine Musikschule des Landes. Zahlt meine Wohnsitzgemeinde für mich mit, wenn ich mehr als das Anfangsgehalt der Verwendungsgruppe C verdiene und die
    Gemeinde der Vereinbarung nicht beigetreten ist?
    Antwort: Nein. Für solche Schüler entfällt die Beitragspflicht der nicht beigetretenen Gemeinden; der Beitrag wird bei Ihnen selbst
    eingehoben. -/
def ktnEinkommenFrage : Bool := AustrianLawLean.KtnMSchG.Finanzierung.befreitNachAbs6 250000 200000

example : ktnEinkommenFrage = true := by decide

/-- Frage (Oberösterreich): Kann eine neue Gemeindemusikschule gefördert werden, die errichtet wird, obwohl es im Gemeindegebiet schon eine
    Landesmusikschule gibt?
    Antwort: Nein. -/
def ooeLandesschuleFrage : Wertung :=
  AustrianLawLean.OoeMSchG.Foerderung.grundvoraussetzungen ⟨true, true, true, true, true, true⟩

example : ooeLandesschuleFrage = .nein := by decide

/-- Frage (Oberösterreich): Ist der Antrag auf den Personalkostenzuschuss für 2025 am 2. Februar 2026 noch rechtzeitig?
    Antwort: Ja. Der 1. Februar 2026 ist ein Sonntag; die Frist endet am nächsten Werktag. -/
def ooeAntragFrage : Option Wertung := AustrianLawLean.OoeMSchG.Foerderung.personalantragRechtzeitig .zivilrecht 2025 ⟨2026, 2, 2⟩

example : ooeAntragFrage = some .ja := by decide +kernel

/-- Frage (Tirol): Hat die Gemeinde einen Anspruch auf die Förderung ihrer Musikschule, wenn sie alle Voraussetzungen erfüllt?
    Antwort: Nein. Die Förderung steht im Ermessen des Landes. -/
def tirAnspruchFrage : Option AustrianLawLean.TirMSchG.Foerderung.Foerderfaehigkeit :=
  AustrianLawLean.TirMSchG.Foerderung.foerderfaehigkeit ⟨2026, 12, 26⟩ ⟨true, true, true, true, true, true, true, true, true⟩

example : tirAnspruchFrage = some .ermessen := by decide +kernel

/-- Frage (Tirol): Darf der Vertrag über den Gemeindebeitrag zur Landesmusikschule eine Kündigung schon nach fünf Jahren erlauben?
    Antwort: Nein. Er darf frühestens nach zehn Jahren kündbar sein, mit mindestens fünf Jahren Frist, schriftlich und mit Grund. -/
def tirKuendigungFrage : Bool := AustrianLawLean.TirMSchG.Foerderung.klauselZulaessig 60 60 true true

example : tirKuendigungFrage = false := by decide

end AustrianLawLean.Fragen.MusikschulenFoerderung
