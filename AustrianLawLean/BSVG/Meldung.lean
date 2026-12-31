import AustrianLawLean.GSVG.Meldung
import AustrianLawLean.BSVG.Pflicht
import AustrianLawLean.Grundlagen.Fristende

/-!
# BSVG: Meldungen, Auskunft, Aufzeichnungen, Strafe und Mittel (§§ 16 bis 22)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008431`. BSVG § 16 (`NOR40233132`), § 17
(`NOR40006027`), § 18 (`NOR40043366`), § 19 (`NOR40006029`), § 20 (`NOR40264413`), § 20a (`NOR40055180`), § 20b
(`NOR40055181`), § 21 (`NOR40146703`), § 22 (`NOR40125258`). BGBl. I Nr. 146/2026 ändert diese Paragraphen nicht.

Zitate:
* **§ 16 Abs 1 BSVG:** „binnen einem Monat nach Eintritt der Voraussetzungen für die Pflichtversicherung beim
  Versicherungsträger eine Anmeldung zu erstatten und die angemeldeten Personen binnen einem Monat nach dem Ende der
  Pflichtversicherung abzumelden.“
* **§ 18 Abs 1 Satz 2 BSVG:** „jede Aufnahme einer Erwerbstätigkeit sowie die Höhe des Erwerbseinkommens und jede Änderung der
  Höhe des Erwerbseinkommens binnen sieben Tagen zu melden, soweit dies für den Fortbestand und das Ausmaß der
  Bezugsberechtigung maßgebend ist.“
* **§ 20 Abs 3 Satz 1 BSVG:** „einen von der Höchstbeitragsgrundlage (§ 23 Abs. 9) zu bemessenden Beitrag zu leisten.“
* **§ 21 BSVG:** „mit Geld bis zu 440 €, im Falle der Uneinbringlichkeit mit Freiheitsstrafe bis zu zwei Wochen bestraft.“

Ergänzend gelesen (nicht gehasht): § 353 Abs 2 BSVG (§ 16 Abs 5 Z 2 für Auslandsdienst am 31. Dezember 2015 in der früheren
Fassung).

## Rechtsprechung

VwGH-Rechtssätze abgefragt für „BSVG §16“ (15 Treffer, die ersten zehn gelesen); OGH nach Norm für §§ 16 bis 22 (nur § 18).
* VwGH 25. 9. 1990, 89/08/0206 (ECLI:AT:VWGH:1990:1989080206.X02): Bei einem Ausnahmegrund nach § 5 entstehe die Anmeldepflicht
  erst mit dessen Wegfall.
* VwGH 15. 5. 2002, 97/08/0652 (ECLI:AT:VWGH:2002:1997080652.X01): Die Zustellung eines neuen Einheitswertbescheides sei eine
  meldepflichtige Änderung.
* OGH 1993, 10ObS189/93 (RS0083688): Der nach § 18 Meldepflichtige müsse bei Anhaltspunkten nachforschen.
* OGH 1996, 10ObS2026/96f (RS0104944): § 18 erfasse nicht die Angaben zur erstmaligen Festsetzung von Leistungen.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt.

**Lesart zu § 20 Abs 7 und 7a:** Eine Frist nennen sie nicht; die Funktion gibt nur die Pflicht aus.

**Abweichungen vom GSVG.** § 16 Abs 1 verpflichtet die Betriebsführer auch zur Anmeldung der Angehörigen; Angehörige der
Unfallversicherung (§ 3 Abs 1 Z 2) nennt er nicht. Zahl und Stellen der Meldepflichtigen weichen ab (§ 16 Abs 5 Z 3: Unfall- oder
Pensionsversicherungsträger; keine Stelle für Wochengeld). § 20 Abs 2 bis 6 (Höchstbeitrag bei Säumnis, Schätzung) und §§ 20a,
20b haben kein Gegenstück in den §§ 18 bis 24 GSVG.

## Befunde

* **Anmeldung binnen einem Monat (`anmeldung_ein_monat`):** Die Betriebsführer melden sich und ihre Angehörigen.
* **Pensionisten melden in sieben Tagen (`pension_sieben_tage`).**
* **Säumnis kostet den Höchstbeitrag (`saeumnis_hoechstbeitrag`):** Solange der Einkommensteuerbescheid fehlt, zählt die
  Höchstbeitragsgrundlage, nach Nachholung wieder die richtige.

## Annahmen

(1) Ob ein Fristende an einem freien Tag rückt, ist offen (`rechtzeitigAvgOderArt5`). (2) „Binnen einem Monat“ zählt ab dem Tag des
Eintritts. (3) Die COVID-19-Sonderregeln zu Fristen im Jahr 2020 sind nicht gerechnet.

## Mutationstest

`tools/mutiere.py`: Die Überlebenden sind vertauschte Argumente symmetrischer, an das GSVG weitergereichter Regeln
(`anmeldeFrist`, `meldeFristFreiwillig`, `bestaetigungGeschuldet`).

## Nicht modelliert

@nicht-modelliert p16/abs5/satz1: Einleitung der Aufzählung, die Stellen rechnet `meldepflichtiger`
@nicht-modelliert p18/abs2/satz1: Einleitung der Z 1; die Belehrung ist Eingabe in `anzeigeFrist`
@nicht-modelliert p20/abs2/satz1: Einleitung der Z 1 und 2, die Fristen rechnen `einkommensbescheidFrist` und `einnahmenBekanntgabe`
@nicht-modelliert p20/abs3/satz2: die Beitragsgrundlage nach § 23 bleibt unberührt, `beitragsBemessung` ändert nur den Beitrag
@nicht-modelliert p20/abs6: Ermächtigung des Trägers zur Anzeige bei Behörden, kein Recht oder Pflicht der Versicherten
@nicht-modelliert p20/abs8/satz1: Einleitung der Aufzählung, gerechnet in `eigentuemerAngaben`
@nicht-modelliert p20b/abs1/satz1: Einleitung der Aufzählung, gerechnet in `auftraggeberFrist`
@nicht-modelliert p22/abs2/satz1: Einleitung der Aufzählung der Mittel der Unfallversicherung, gerechnet in `mittel`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16 bis 22 BSVG, VwGH 89/08/0206 | `anmeldung_ein_monat`, `pension_sieben_tage`, `saeumnis_hoechstbeitrag`, `bsvg_strafrahmen_440`

namespace AustrianLawLean.BSVG.Meldung

open AustrianLawLean.Grundlagen (Datum Meldefrist)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigAvgOderArt5)

/-! ## § 16: Meldungen der Pflichtversicherten -/

/-- § 16 Abs 1: Anmeldung nach Eintritt und Abmeldung nach Ende, je binnen einem Monat (wie § 18 Abs 1 GSVG).
    @key p16/abs1 -/
def anmeldeFrist (beginnEingetreten endeEingetreten : Bool) : Option Meldefrist :=
  GSVG.Meldung.meldeFrist beginnEingetreten endeEingetreten

/-- § 16 Abs 1: War die Meldung rechtzeitig? Die Monatsfrist läuft ab dem Eintritt; bei einem Ausnahmegrund nach § 5 erst ab
    dessen Wegfall (VwGH 89/08/0206). -/
def anmeldungRechtzeitig (eintritt meldung : Datum) (ausnahmeWeg : Option Datum) : Wertung :=
  rechtzeitigAvgOderArt5 ((ausnahmeWeg.getD eintritt).plusMonate 1) meldung

/-- § 16 Abs 2: Jede bedeutsame Änderung binnen derselben Frist, unabhängig von der Beitragsgrundlagenoption.
    @key p16/abs2 -/
def aenderungFrist (bedeutsam : Bool) : Option Meldefrist := GSVG.Meldung.meldeFristAenderung bedeutsam

/-- § 16 Abs 3: Übertragung auf Bevollmächtigte; Name und Anschrift unter deren Mitfertigung dem Träger.
    @key p16/abs3/satz1, p16/abs3/satz2 -/
def bevollmaechtigungOrdnungsgemaess (uebertragen nameAnschriftMitgefertigt : Bool) : Bool :=
  uebertragen && nameAnschriftMitgefertigt

/-- Gruppen, für die gemeldet wird. -/
inductive Gruppe where
  /-- Betriebsführer und Gesellschafter nach § 2 Abs 1 Z 1 und 1a selbst. -/
  | selbst
  /-- Angehörige nach § 2 Abs 1 Z 2 bis 4. -/
  | angehoerige
  | reha
  | wehrdienst
  | zivildienst
  | uebergangsgeld
  | erziehende
  | familienzeit
  /-- Angehörige nach § 3 Abs 1 Z 2 (nur Unfallversicherung). -/
  | uvAngehoerige
  deriving DecidableEq, Repr

/-- Die meldende Stelle. -/
inductive Stelle where
  | betriebsfuehrer
  | einrichtung
  | verteidigungsministerium
  | innenministerium
  | unfallOderPensionsversicherungstraeger
  | krankenversicherungstraeger
  deriving DecidableEq, Repr

/-- § 16 Abs 1, 4 und 5: Wer meldet. `none`: § 16 nennt niemanden (Angehörige nur der Unfallversicherung).
    @key p16/abs4, p16/abs5/z1, p16/abs5/z2, p16/abs5/z3, p16/abs5/z4, p16/abs5/z5 -/
def meldepflichtiger : Gruppe → Option Stelle
  | .selbst => some .betriebsfuehrer
  | .angehoerige => some .betriebsfuehrer
  | .reha => some .einrichtung
  | .wehrdienst => some .verteidigungsministerium
  | .zivildienst => some .innenministerium
  | .uebergangsgeld => some .unfallOderPensionsversicherungstraeger
  | .erziehende => some .krankenversicherungstraeger
  | .familienzeit => some .krankenversicherungstraeger
  | .uvAngehoerige => none

/-! ## §§ 17 bis 19: freiwillig Versicherte, Leistungsempfänger, Form -/

/-- § 17: Weiter- und Selbstversicherte melden bedeutsame Änderungen binnen einem Monat.
    @key p17/t1 -/
def meldeFristFreiwillig (weiterOderSelbstversichert bedeutsam : Bool) : Option Meldefrist :=
  GSVG.Meldung.meldeFristFreiwillig weiterOderSelbstversichert bedeutsam

/-- § 18: Anzeige der Leistungs- und Zahlungsempfänger (Verhältnisse und Wohnsitz zwei Wochen, Erwerb während der Pension sieben
    Tage, außer Waisen; Rentenanpassung der Versorgung nicht) und belehrter Antragsteller (dieselbe Regel wie § 20 GSVG).
    @key p18/abs1/satz1, p18/abs1/satz2, p18/abs1/satz3, p18/abs2/z1 -/
def anzeigeFrist (empfaengerOderBelehrterAntragsteller pensionOhneWaisen massgebend : Bool) (a : GSVG.Meldung.Aenderung) :
    Option Meldefrist :=
  GSVG.Meldung.anzeigeFrist empfaengerOderBelehrterAntragsteller pensionOhneWaisen massgebend a

/-- § 19 Abs 1: Ordnungsgemäß mit Vordruck, oder schriftlich bzw. elektronisch mit allen wesentlichen Angaben.
    @key p19/abs1 -/
def ordnungsgemaess (vordruck schriftlichOderElektronisch alleWesentlichenAngaben : Bool) : Bool :=
  GSVG.Meldung.ordnungsgemaess vordruck schriftlichOderElektronisch alleWesentlichenAngaben

/-- § 19 Abs 2: Bestätigung auf Verlangen, wenn der ausgefüllte, freigemachte Vordruck vorgelegt wird.
    @key p19/abs2 -/
def bestaetigungGeschuldet (verlangt vordruckAusgefuelltFrankiert : Bool) : Bool :=
  GSVG.Meldung.bestaetigungGeschuldet verlangt vordruckAusgefuelltFrankiert

/-! ## § 20: Auskunftspflicht -/

/-- § 20 Abs 1: Auskunft geben Betriebsführer und Gesellschafter (Z 1, 1a) sowie Empfänger; mit Vollmacht nach § 16 Abs 3 die
    Bevollmächtigten.
    @key p20/abs1/satz1 -/
def auskunftPflichtig (betriebsfuehrerOderGesellschafter empfaenger bevollmaechtigter : Bool) : Bool :=
  betriebsfuehrerOderGesellschafter || empfaenger || bevollmaechtigter

/-- § 20 Abs 1: Auskunft auf Anfrage binnen zwei Wochen (wie § 22 GSVG).
    @key p20/abs1/satz1 -/
def auskunftFrist (angefragt : Bool) : Option Meldefrist := GSVG.Meldung.auskunftFrist angefragt

/-- § 20 Abs 1 Satz 2 und 3: Belege und Aufzeichnungen binnen derselben Frist vorlegen oder Einsicht gewähren, wenn sie für das
    Versicherungsverhältnis von Bedeutung sind; die Beitragsauskünfte und Abgabenbescheide jedenfalls.
    @key p20/abs1/satz2, p20/abs1/satz3 -/
def einsichtFrist (verlangt bedeutsamOderBeitragsbezogen : Bool) : Option Meldefrist :=
  if verlangt && bedeutsamOderBeitragsbezogen then some (.wochen 2) else none

/-- § 20 Abs 2 Z 1: Ist nicht nur der Versicherungswert maßgeblich und die Grundlage nach § 23 Abs 4 zu bilden, ist der letzte
    rechtskräftige Einkommensteuerbescheid unverzüglich vorzulegen.
    @key p20/abs2/z1 -/
def einkommensbescheidFrist (nichtNurVersicherungswert nachAbs4 : Bool) : Option Meldefrist :=
  if nichtNurVersicherungswert && nachAbs4 then some .unverzueglich else none

/-- § 20 Abs 2 Z 2: Ist die Grundlage nach § 23 Abs 4b bis 4e zu bilden, sind die Einnahmen bis 30. April des Folgejahres
    bekanntzugeben.
    @key p20/abs2/z2 -/
def einnahmenBekanntgabe (beitragsjahr : Nat) (tag : Datum) : Wertung := rechtzeitigAvgOderArt5 ⟨beitragsjahr + 1, 4, 30⟩ tag

/-- § 20 Abs 3 Satz 1 und Abs 4: Wer den Einkommensteuerbescheid, die Einkommensnachweise oder andere verlangte Abgabenbescheide
    nicht rechtzeitig vorlegt oder die Prüfung vereitelt, zahlt solange vom Höchstbeitrag; nach Nachholung nur den bei
    rechtzeitiger Erfüllung geschuldeten. Cent je Monat.
    @key p20/abs3/satz1, p20/abs4 -/
def beitragsBemessung (saeumigOderVereitelt nachgeholt : Bool) (bgl hoechst : Nat) : Nat :=
  if saeumigOderVereitelt && !nachgeholt then hoechst else bgl

/-- § 20 Abs 5: Schätzung aus anderen Ermittlungen oder gleichartigen Betrieben, wenn Unterlagen fehlen, unvollständig sind oder
    verweigert werden, oder für Teilflächen ohne Einheitswert.
    @key p20/abs5/satz1, p20/abs5/satz2 -/
def schaetzungZulaessig (fehlen unvollstaendig verweigert teilflaecheOhneEw : Bool) : Bool :=
  fehlen || unvollstaendig || verweigert || teilflaecheOhneEw

/-- § 20 Abs 7 und 7a: Versicherte geben Auskunft zum Zusatzbeitrag für Angehörige (§ 24b) und zu ausländischen Renten (§ 26a).
    @key p20/abs7, p20/abs7a -/
def zusatzAuskunft (versichert massgebend : Bool) : Bool := versichert && massgebend

/-- Angaben der Eigentümer nach § 20 Abs 8. -/
inductive Angabe where
  | flaechenausmassKulturart
  | eigenbewirtschaftungOderUeberlassung
  | bewirtschafterNameAnschriftRechtstitel
  deriving DecidableEq, Repr

/-- § 20 Abs 8: Eigentümer land(forst)wirtschaftlicher Betriebe oder Flächen geben auf Anfrage binnen zwei Wochen diese Angaben;
    bei Überlassung auch Name, Anschrift und Rechtstitel. Ohne Anfrage keine.
    @key p20/abs8/z1, p20/abs8/z2, p20/abs8/z3 -/
def eigentuemerAngaben (angefragt ueberlassen : Bool) : List Angabe × Option Meldefrist :=
  if !angefragt then ([], none)
  else ([.flaechenausmassKulturart, .eigenbewirtschaftungOderUeberlassung] ++
    (if ueberlassen then [.bewirtschafterNameAnschriftRechtstitel] else []), some (.wochen 2))

/-! ## §§ 20a, 20b: Aufzeichnungen und Auftraggeber -/

/-- Art der Einnahmen. -/
inductive Einnahme where
  /-- Einnahmen aus den Tätigkeiten, nach denen die Grundlage nach § 23 Abs 4b gebildet wird. -/
  | nebentaetigkeit
  /-- Dienstleistungen auf Selbstkostenbasis ohne Verrechnung der eigenen Arbeitskraft. -/
  | selbstkostenOhneArbeit
  /-- Vermietungen in der zwischenbetrieblichen Zusammenarbeit. -/
  | zwischenbetrieblicheVermietung
  deriving DecidableEq, Repr

/-- § 20a: Die Betriebsführer nach § 2 Abs 1 Z 1 zeichnen die Einnahmen aus Nebentätigkeiten auf; die beiden Ausnahmen nicht.
    @key p20a/t1/satz1, p20a/t1/satz2 -/
def aufzeichnungspflichtig (betriebsfuehrerZ1 : Bool) (e : Einnahme) : Bool :=
  betriebsfuehrerZ1 && (decide (e = .nebentaetigkeit))

/-- § 20b Abs 1: Unternehmen und Körperschaften, die Dienstleistungen der Anlage 2 beauftragt haben, teilen auf Anfrage binnen
    zwei Wochen Name und Anschrift, Art und Entgelt mit.
    @key p20b/abs1/z1, p20b/abs1/z2, p20b/abs1/z3 -/
def auftraggeberFrist (unternehmenOderKoerperschaft beauftragt angefragt : Bool) : Option Meldefrist :=
  if unternehmenOderKoerperschaft && beauftragt && angefragt then some (.wochen 2) else none

/-- § 20b Abs 2: Wer solche Dienstleistungen erbracht hat, gibt den Auftraggebern die nötigen Auskünfte.
    @key p20b/abs2 -/
def auftragnehmerAuskunft (erbracht noetig : Bool) : Bool := erbracht && noetig

/-! ## §§ 21, 22: Strafe und Mittel -/

/-- § 21: Höchstes Strafmaß in Euro und Ersatzfreiheitsstrafe in Wochen bei Verstoß gegen Melde-, Anzeige- oder Auskunftspflicht,
    wenn keine strengere Strafe gilt (wie § 23 GSVG).
    @key p21/t1 -/
def hoechststrafe (verstoss strengereAndereStrafe : Bool) : Option (Nat × Nat) :=
  GSVG.Meldung.hoechststrafe verstoss strengereAndereStrafe

/-- Quellen der Mittel. -/
inductive Quelle where
  | beitraegeVersicherte
  | bundesbeitrag
  | beitraegeP51P74Asvg
  | sonstigeEinnahmen
  | betriebsbeitraege
  | zuschlag
  | beitraegeP30Abs6
  | beitraegeP30Abs7
  deriving DecidableEq, Repr

/-- § 22: Kranken- und Pensionsversicherung durch Beiträge und Bundesbeitrag; Unfallversicherung durch die genannten Beiträge und
    Einnahmen.
    @key p22/abs1, p22/abs2/lita, p22/abs2/litb, p22/abs2/litc, p22/abs2/litd, p22/abs2/s1 -/
def mittel (unfall : Bool) : List Quelle :=
  if unfall then
    [.beitraegeP51P74Asvg, .sonstigeEinnahmen, .betriebsbeitraege, .zuschlag, .beitraegeP30Abs6, .beitraegeP30Abs7]
  else [.beitraegeVersicherte, .bundesbeitrag]

/-! ## Sätze -/

/-- Befund: Ein Monat für An- und Abmeldung. -/
theorem anmeldung_ein_monat :
    anmeldeFrist true false = some (.monate 1) ∧ anmeldeFrist false true = some (.monate 1) ∧ anmeldeFrist false false = none := by
  decide

/-- Befund: Erwerb während der Pension binnen sieben Tagen. -/
theorem pension_sieben_tage :
    anzeigeFrist true true true .erwerb = some (.tage 7) ∧ anzeigeFrist true true true .verhaeltnisse = some (.wochen 2) ∧
    anzeigeFrist true true false .wohnsitz = some (.wochen 2) ∧ anzeigeFrist false true true .erwerb = none := by decide

/-- Befund: Wer säumig ist, zahlt vom Höchstbeitrag; nach Nachholung nur die richtige Grundlage. -/
theorem saeumnis_hoechstbeitrag (b h : Nat) :
    beitragsBemessung true false b h = h ∧ beitragsBemessung true true b h = b ∧ beitragsBemessung false false b h = b := by
  simp [beitragsBemessung]

/-- Befund: Höchstens 440 Euro, ersatzweise zwei Wochen. -/
theorem bsvg_strafrahmen_440 :
    hoechststrafe true false = some (440, 2) ∧ hoechststrafe true true = none ∧ hoechststrafe false false = none := by decide

/-! ## Beispiele -/

example : anmeldungRechtzeitig ⟨2026, 3, 11⟩ ⟨2026, 4, 11⟩ none = .ja ∧ anmeldungRechtzeitig ⟨2026, 3, 11⟩ ⟨2026, 4, 13⟩ none = .ja ∧
    anmeldungRechtzeitig ⟨2027, 2, 26⟩ ⟨2027, 3, 30⟩ none = .offen ∧
    anmeldungRechtzeitig ⟨2026, 3, 11⟩ ⟨2026, 4, 14⟩ none = .nein ∧
    anmeldungRechtzeitig ⟨2026, 3, 11⟩ ⟨2026, 9, 1⟩ (some ⟨2026, 8, 10⟩) = .ja ∧
    anmeldungRechtzeitig ⟨2026, 3, 11⟩ ⟨2026, 9, 11⟩ (some ⟨2026, 8, 10⟩) = .nein := by
  decide +kernel

example : aenderungFrist true = some (.monate 1) ∧ aenderungFrist false = none ∧ bevollmaechtigungOrdnungsgemaess true true = true ∧
    bevollmaechtigungOrdnungsgemaess true false = false ∧ bevollmaechtigungOrdnungsgemaess false true = false := by decide

example : meldepflichtiger .selbst = some .betriebsfuehrer ∧ meldepflichtiger .angehoerige = some .betriebsfuehrer ∧
    meldepflichtiger .reha = some .einrichtung ∧ meldepflichtiger .wehrdienst = some .verteidigungsministerium ∧
    meldepflichtiger .zivildienst = some .innenministerium ∧
    meldepflichtiger .uebergangsgeld = some .unfallOderPensionsversicherungstraeger ∧
    meldepflichtiger .erziehende = some .krankenversicherungstraeger ∧
    meldepflichtiger .familienzeit = some .krankenversicherungstraeger ∧ meldepflichtiger .uvAngehoerige = none := by decide

example : meldeFristFreiwillig true true = some (.monate 1) ∧ meldeFristFreiwillig false true = none ∧
    meldeFristFreiwillig true false = none := by decide

example : ordnungsgemaess true false false = true ∧ ordnungsgemaess false true false = false ∧
    ordnungsgemaess false true true = true ∧ ordnungsgemaess false false true = false ∧
    bestaetigungGeschuldet true true = true ∧ bestaetigungGeschuldet true false = false := by decide

example : auskunftPflichtig true false false = true ∧ auskunftPflichtig false true false = true ∧
    auskunftPflichtig false false true = true ∧ auskunftPflichtig false false false = false ∧
    auskunftFrist true = some (.wochen 2) ∧ auskunftFrist false = none ∧ einsichtFrist true true = some (.wochen 2) ∧
    einsichtFrist true false = none ∧ einsichtFrist false true = none := by decide

example : einkommensbescheidFrist true true = some .unverzueglich ∧ einkommensbescheidFrist false true = none ∧
    einkommensbescheidFrist true false = none := by decide

example : einnahmenBekanntgabe 2027 ⟨2028, 4, 30⟩ = .ja ∧ einnahmenBekanntgabe 2027 ⟨2028, 5, 2⟩ = .ja ∧
    einnahmenBekanntgabe 2027 ⟨2028, 5, 3⟩ = .nein ∧ einnahmenBekanntgabe 2026 ⟨2027, 5, 3⟩ = .nein ∧
    einnahmenBekanntgabe 2026 ⟨2027, 4, 30⟩ = .ja := by decide +kernel

example : schaetzungZulaessig true false false false = true ∧ schaetzungZulaessig false true false false = true ∧
    schaetzungZulaessig false false true false = true ∧ schaetzungZulaessig false false false true = true ∧
    schaetzungZulaessig false false false false = false ∧ zusatzAuskunft true true = true ∧ zusatzAuskunft false true = false ∧
    zusatzAuskunft true false = false := by decide

example : eigentuemerAngaben false true = ([], none) ∧
    eigentuemerAngaben true false = ([.flaechenausmassKulturart, .eigenbewirtschaftungOderUeberlassung], some (.wochen 2)) ∧
    eigentuemerAngaben true true = ([.flaechenausmassKulturart, .eigenbewirtschaftungOderUeberlassung,
      .bewirtschafterNameAnschriftRechtstitel], some (.wochen 2)) := by decide

example : aufzeichnungspflichtig true .nebentaetigkeit = true ∧ aufzeichnungspflichtig false .nebentaetigkeit = false ∧
    aufzeichnungspflichtig true .selbstkostenOhneArbeit = false ∧
    aufzeichnungspflichtig true .zwischenbetrieblicheVermietung = false := by decide

example : auftraggeberFrist true true true = some (.wochen 2) ∧ auftraggeberFrist false true true = none ∧
    auftraggeberFrist true false true = none ∧ auftraggeberFrist true true false = none ∧ auftragnehmerAuskunft true true = true ∧
    auftragnehmerAuskunft true false = false ∧ auftragnehmerAuskunft false true = false := by decide

example : mittel false = [.beitraegeVersicherte, .bundesbeitrag] ∧ mittel true = [.beitraegeP51P74Asvg, .sonstigeEinnahmen,
    .betriebsbeitraege, .zuschlag, .beitraegeP30Abs6, .beitraegeP30Abs7] := by decide

end AustrianLawLean.BSVG.Meldung
