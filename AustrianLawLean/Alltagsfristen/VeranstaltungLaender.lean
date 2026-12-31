import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.NOeVAG.Anzeige
import AustrianLawLean.StmkVAG.Anzeige
import AustrianLawLean.KtnVAG.Anzeige
import AustrianLawLean.SbgVAG.Anmeldung
import AustrianLawLean.TirVAG.Anmeldung
import AustrianLawLean.VbgVAG.Bewilligung
import AustrianLawLean.WrVG.Verfahren

/-!
# Anmelde- und Antragsfristen für Veranstaltungen (Länder)

Die Zeilen der Fristen-Seite aus den Veranstaltungsgesetzen von Niederösterreich, Steiermark, Kärnten, Salzburg, Tirol, Vorarlberg und
Wien (nur die Anzeigen; für die Anmeldung nennt das Wiener Gesetz keine Frist). Burgenland und Oberösterreich haben kein Fachmodul und
daher keine Zeile. Der Wortlaut steht in den Fachmodulen, für § 36 Abs 4 Wr. VG hier: Die Aufstellung ist „mindestens zwei Wochen vorher
anzuzeigen (§ 5 Z 4)“ (RIS, `LWI40017607`, CC BY 4.0). Alle Fristen sind am 30. Dezember 2026 in der Fassung dieses Tages und in der
zum 2. Jänner 2027 gelesen, sie sind gleich.

Alle Fristen laufen rückwärts. Ob ein Samstag, Sonntag oder Feiertag als letzter Tag vorrückt, ist offen (`frei`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Veranstaltung anmelden, anzeigen oder bewilligen lassen (Veranstaltungsgesetze von sieben Ländern) | `veranstaltung_noe`, `veranstaltung_stmk`, `veranstaltung_ktn`, `veranstaltung_sbg`, `veranstaltung_tirol`, `veranstaltung_vbg`, `veranstaltung_wien`

namespace AustrianLawLean.Alltagsfristen.VeranstaltungLaender

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieser Gesetze. -/
inductive Zeile where
  /-- § 4 Abs 2 NÖ Veranstaltungsgesetz, Gemeinde. -/
  | noeGemeinde
  /-- § 4 Abs 2, übrige Behörden. -/
  | noeSonst
  /-- § 7 Abs 2 Stmk. VAG 2012. -/
  | stmkMeldung
  /-- § 8 Abs 2. -/
  | stmkAnzeige
  /-- § 9 Abs 2; das Fachmodul rechnet diese Frist nicht. -/
  | stmkGross
  /-- § 15 Abs 1 lit c K-VAG 2010. -/
  | ktnGross
  /-- § 15 Abs 1 lit b. -/
  | ktnMittel
  /-- § 15 Abs 1 lit a. -/
  | ktnKlein
  /-- § 14 Abs 1 S.VAG 2026: sieben Werktage; dass nur Werktage zählen, sagt die Spalte „Ab wann“. -/
  | sbgAnmeldung
  /-- § 6 Abs 2 Tir. VAG 2003. -/
  | tirAnmeldung
  /-- § 6 Abs 2 lit a. -/
  | tirGross
  /-- § 6 Abs 2 lit b. -/
  | tirStrasse
  /-- § 5 Abs 2 Vbg. Veranstaltungsgesetz. -/
  | vbgFremd
  /-- § 14 Abs 3 Wr. VG. -/
  | wienMobil
  /-- § 36 Abs 4. -/
  | wienEinfach
  /-- § 23 Abs 8. -/
  | wienMusik
  /-- § 15 Abs 3. -/
  | wienApparate
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .noeGemeinde => .wochen 4
  | .noeSonst => .wochen 8
  | .stmkMeldung => .wochen 2
  | .stmkAnzeige => .wochen 6
  | .stmkGross => .monate 3
  | .ktnGross => .monate 2
  | .ktnMittel => .monate 1
  | .ktnKlein => .tage 14
  | .sbgAnmeldung => .tage 7
  | .tirAnmeldung => .wochen 4
  | .tirGross => .wochen 6
  | .tirStrasse => .wochen 1
  | .vbgFremd => .wochen 4
  | .wienMobil => .wochen 4
  | .wienEinfach => .wochen 2
  | .wienMusik => .wochen 1
  | .wienApparate => .wochen 1

def beginn : Zeile → Beginn
  | .noeGemeinde => .rueckwaertsGewollterBeginn
  | .noeSonst => .rueckwaertsGewollterBeginn
  | .stmkMeldung => .rueckwaertsGewollterBeginn
  | .stmkAnzeige => .rueckwaertsGewollterBeginn
  | .stmkGross => .rueckwaertsGewollterBeginn
  | .ktnGross => .rueckwaertsGewollterBeginn
  | .ktnMittel => .rueckwaertsGewollterBeginn
  | .ktnKlein => .rueckwaertsGewollterBeginn
  | .sbgAnmeldung => .eintrittEreignis
  | .tirAnmeldung => .rueckwaertsGewollterBeginn
  | .tirGross => .rueckwaertsGewollterBeginn
  | .tirStrasse => .rueckwaertsGewollterBeginn
  | .vbgFremd => .rueckwaertsGewollterBeginn
  | .wienMobil => .rueckwaertsBetriebsbeginn
  | .wienEinfach => .rueckwaertsBetriebsbeginn
  | .wienMusik => .rueckwaertsGewollterBeginn
  | .wienApparate => .rueckwaertsBetriebsbeginn

def frei : Zeile → Frei
  | .noeGemeinde => .offen
  | .noeSonst => .offen
  | .stmkMeldung => .offen
  | .stmkAnzeige => .offen
  | .stmkGross => .offen
  | .ktnGross => .offen
  | .ktnMittel => .offen
  | .ktnKlein => .offen
  | .sbgAnmeldung => .offen
  | .tirAnmeldung => .offen
  | .tirGross => .offen
  | .tirStrasse => .offen
  | .vbgFremd => .offen
  | .wienMobil => .offen
  | .wienEinfach => .offen
  | .wienMusik => .offen
  | .wienApparate => .offen

/-- Beginn am Dienstag, 15. Juni 2027: bei der Gemeinde ist der 18. Mai rechtzeitig, der 19. nicht; sonst der 20. April, der 21. nicht. -/
theorem veranstaltung_noe :
    NOeVAG.Anzeige.anmeldefristTage .gemeinde = 7 * (dauer .noeGemeinde).zahl ∧
    NOeVAG.Anzeige.anmeldefristTage .bezirksverwaltungsbehoerde = 7 * (dauer .noeSonst).zahl ∧
    NOeVAG.Anzeige.anmeldefristTage .landesregierung = 7 * (dauer .noeSonst).zahl ∧
    NOeVAG.Anzeige.anmeldungRechtzeitigAm .gemeinde ⟨2027, 6, 15⟩ ⟨2027, 5, 18⟩ = .ja ∧
    NOeVAG.Anzeige.anmeldungRechtzeitigAm .gemeinde ⟨2027, 6, 15⟩ ⟨2027, 5, 19⟩ = .nein ∧
    NOeVAG.Anzeige.anmeldungRechtzeitigAm .landesregierung ⟨2027, 6, 15⟩ ⟨2027, 4, 20⟩ = .ja ∧
    NOeVAG.Anzeige.anmeldungRechtzeitigAm .landesregierung ⟨2027, 6, 15⟩ ⟨2027, 4, 21⟩ = .nein := by decide +kernel

/-- Meldung und Anzeige wie im Fachmodul. Für die Bewilligung nennt es keine Zahl; ihre drei Monate stehen nur hier. -/
theorem veranstaltung_stmk :
    StmkVAG.Anzeige.frist .melden = some (7 * (dauer .stmkMeldung).zahl) ∧
    StmkVAG.Anzeige.frist .anzeigen = some (7 * (dauer .stmkAnzeige).zahl) ∧
    StmkVAG.Anzeige.frist .bewilligen = none ∧ dauer .stmkGross = .monate 3 := by decide +kernel

/-- Die drei Gruppen des § 15 Abs 1, mit derselben Einheit wie im Fachmodul. -/
theorem veranstaltung_ktn :
    KtnVAG.Anzeige.antragsfrist .abc = .monate (dauer .ktnGross).zahl ∧ dauer .ktnGross = .monate 2 ∧
    KtnVAG.Anzeige.antragsfrist .defgh = .monate (dauer .ktnMittel).zahl ∧ dauer .ktnMittel = .monate 1 ∧
    KtnVAG.Anzeige.antragsfrist .ij = .tage (dauer .ktnKlein).zahl ∧ dauer .ktnKlein = .tage 14 := by decide +kernel

/-- Sieben Werktage genügen, sechs nicht; mit besonderen Umständen genügen drei, zwei nicht. -/
theorem veranstaltung_sbg :
    SbgVAG.Anmeldung.rechtzeitig ⟨2027, 6, 7⟩ (dauer .sbgAnmeldung).zahl .nein = some .ja ∧
    SbgVAG.Anmeldung.rechtzeitig ⟨2027, 6, 7⟩ ((dauer .sbgAnmeldung).zahl - 1) .nein = some .nein ∧
    SbgVAG.Anmeldung.rechtzeitig ⟨2027, 6, 7⟩ 3 .ja = some .ja ∧
    SbgVAG.Anmeldung.rechtzeitig ⟨2027, 6, 7⟩ 2 .ja = some .nein := by decide +kernel

/-- Bis 1 000 Personen vier Wochen, darüber sechs, Straßenmusik eine Woche; Straßenmusik vor mehr als 1 000 Personen: beide Fristen. -/
theorem veranstaltung_tirol :
    TirVAG.Anmeldung.fristTage (TirVAG.Anmeldung.beispielFest 1000) = [7 * (dauer .tirAnmeldung).zahl] ∧
    TirVAG.Anmeldung.fristTage (TirVAG.Anmeldung.beispielFest 1001) = [7 * (dauer .tirGross).zahl] ∧
    TirVAG.Anmeldung.fristTage { TirVAG.Anmeldung.beispielFest 1000 with strassenmusik := true } = [7 * (dauer .tirStrasse).zahl] ∧
    TirVAG.Anmeldung.fristTage { TirVAG.Anmeldung.beispielFest 1001 with strassenmusik := true } =
      [7 * (dauer .tirStrasse).zahl, 7 * (dauer .tirGross).zahl] := by decide +kernel

/-- Beginn am Dienstag, 15. Juni 2027: Die Anzeige am 18. Mai ist rechtzeitig, am 19. nicht. -/
theorem veranstaltung_vbg :
    dauer .vbgFremd = .wochen 4 ∧
    VbgVAG.Bewilligung.anzeigeRechtzeitig ⟨2027, 6, 15⟩ ⟨2027, 5, 18⟩ = .ja ∧
    VbgVAG.Bewilligung.anzeigeRechtzeitig ⟨2027, 6, 15⟩ ⟨2027, 5, 19⟩ = .nein := by decide +kernel

/-- Die Vorlaufzeiten der Anzeigen; vor der Entscheidung über eine Anmeldung darf in keinem Verfahren durchgeführt werden. -/
theorem veranstaltung_wien :
    WrVG.Verfahren.vorlaufMobileAnlage = 7 * (dauer .wienMobil).zahl ∧
    WrVG.Verfahren.vorlaufZweiWochen = 7 * (dauer .wienEinfach).zahl ∧
    WrVG.Verfahren.vorlaufWoche = 7 * (dauer .wienMusik).zahl ∧
    WrVG.Verfahren.vorlaufWoche = 7 * (dauer .wienApparate).zahl ∧
    WrVG.Verfahren.durchfuehrungW ⟨2027, 6, 15⟩ .voll false false = .nein ∧
    WrVG.Verfahren.durchfuehrungW ⟨2027, 6, 15⟩ .vereinfacht false false = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.VeranstaltungLaender
