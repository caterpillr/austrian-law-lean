import AustrianLawLean.EuWO.Wahlhandlung

/-!
# Europawahl: Stimmabgabe, besondere Wahlsprengel und Wahlbehörden, amtlicher Stimmzettel (§§ 54 bis 61 EuWO)

Fassung: RIS, geltende Fassungen am 25. Dezember 2026 (Europawahlordnung – EuWO, BGBl. Nr. 117/1996,
Gesetzesnummer 10001436): § 54 (`NOR40250931`), § 55 (`NOR40250932`), § 56 (`NOR40250933`), § 57
(`NOR40250934`), § 58 (`NOR40250935`), § 59 (`NOR40250936`), § 60 (`NOR40250937`), § 61 (`NOR40250938`). Quelle
aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 56 Abs 1: „Wähler, denen eine Wahlkarte ausgestellt wurde, haben neben der Wahlkarte auch noch eine der im § 53
Abs. 2 angeführten Urkunden oder amtlichen Bescheinigungen vorzuweisen, aus der sich die Identität mit der in der
Wahlkarte bezeichneten Person ergibt.“

§ 57 Abs 1: Die Wahlbehörde entscheidet über die Zulassung „nur dann“, wenn sich Zweifel über die Identität ergeben.
Einspruch kann „nur so lange“ erhoben werden, „als die Person, deren Wahlberechtigung angefochten wird, ihre Stimme
nicht abgegeben hat“. Abs 2: Die Entscheidung „ist endgültig“.

§ 59 Abs 1: Die besonderen Wahlbehörden sind „spätestens am 21. Tag vor dem Wahltag“ einzurichten; das Beisein von
Wahlzeugen „sowie von höchstens zwei akkreditierten Personen gemäß § 9a Abs. 3 ist zulässig“.

§ 61 Abs 1: „Zur Stimmabgabe darf nur der amtliche Stimmzettel übergeben werden.“ Abs 3: „Das Ausmaß hat zumindest
dem Format DIN A4 zu entsprechen.“ Abs 4: „zuzüglich einer Reserve von 15 Prozent“; „Eine weitere Reserve von
5 Prozent“ erhält die Bezirksverwaltungsbehörde.

## Geltungsbeginn

§§ 54 Abs 1 und 2, 55, 56 Abs 1, 57 Abs 1, 58, 59, 60 und 61 Abs 2 gelten in der Fassung des
Wahlrechtsänderungsgesetzes 2023 seit 1. Jänner 2024 (§ 91 Abs 17). Die Funktionen mit Wahltag liefern für
Wahltage davor `none`; die früheren Fassungen sind nicht modelliert. Funktionen ohne Wahltag geben die geltende
Fassung wieder und sind nur für Wahltage ab 2024 gedacht.

## Lesarten

* § 56 Abs 1 verlangt von Wahlkartenwählern eine Urkunde. Ob § 53 Abs 3 (persönliche Bekanntheit) auch ihnen hilft,
  sagt der Text nicht; bei persönlicher Bekanntheit ohne Urkunde ist das Ergebnis `offen`, ohne sie `nein`.
* § 61 Abs 4: Die Reserven werden auf die Zahl der Wahlberechtigten bezogen; das Gesetz regelt keine Rundung, das
  Modell gibt die Spanne aus Ab- und Aufrunden.
* § 61 Abs 5: Ob „unbefugt“ auch für die den amtlichen Stimmzetteln gleichen oder ähnlichen gilt, sagt der Satz nicht
  ausdrücklich; bei befugtem Handeln mit solchen Stimmzetteln ist das Ergebnis `offen`.
* § 61 Abs 3: DIN A4 wird als mindestens 210 mal 297 mm gelesen, in beiden Richtungen.

## Rechtsprechung

Die Abfrage der Rechtssätze beim VfGH und VwGH zu §§ 57, 58 und 61 EuWO ergab keinen Treffer (Stand 25. Dezember 2026).
VfGH W I 2/2014 (ECLI:AT:VFGH:2014:WI2.2014) betrifft unter anderem Stimmabgabe mittels Briefwahl und die Reihenfolge
auf dem amtlichen Stimmzettel, nicht die hier gerechneten Regeln.

## Nicht modelliert

* Die Vermerke im Abstimmungs- und im Wählerverzeichnis (§ 55) und die Übergabe der Kuverts im Einzelnen (§ 54 Abs 3).
* Die Verteilung der Stimmzettel über Landes- und Bezirksbehörden (§ 61 Abs 4 Satz 1) und die Empfangsbestätigung.
* Die Feststellung des Ergebnisses durch die bestimmten Wahlbehörden (§ 59 Abs 3 und 4).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 54 bis 61 EuWO | `einspruch_nur_vorher`, `ohne_urkunde`, `reserve_spanne`, `verfall_nur_bei_abs5`

namespace AustrianLawLean.EuWO.Stimmabgabe

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BPraesWG.Briefwahl (inkrafttreten)
open AustrianLawLean.EuWO.Wahlhandlung (Rahmen)

/-! ## Stimmzettel in der Wahlzelle (§ 54) -/

/-- § 54 Abs 2 und 4: Was bekommt der Wähler vom Wahlleiter? `fehlt` heißt, ein mit der Wahlkarte ausgehändigter
    Stimmzettel steht nicht zur Verfügung; `verschrieben` mit `verlangt` gibt nach Abs 4 einen weiteren, und die
    Aushändigung ist nach Abs 5 im Abstimmungsverzeichnis festzuhalten (`vermerken`).
    @key 10001436/p54/abs2/satz2
    @key 10001436/p54/abs4/satz1
    @key 10001436/p54/abs5
    @nicht-modelliert 10001436/p54/abs1: Ausweisen und Ausfolgung bei Eintragung.
    @nicht-modelliert 10001436/p54/abs2/satz1: Öffnen des Briefumschlags.
    @nicht-modelliert 10001436/p54/abs2/satz3: Gleiches für das Wahlkuvert.
    @nicht-modelliert 10001436/p54/abs3: Ablauf in der Wahlzelle.
    @nicht-modelliert 10001436/p54/abs4/satz2: Pflicht zum Zerreißen des ersten Stimmzettels. -/
structure Ausgabe where
  weitererStimmzettel : Bool
  vermerken : Wertung
  deriving DecidableEq, Repr

/-- Ausgabe eines Stimmzettels nach § 54 Abs 2, 4 und 5. Abs 5 verlangt den Vermerk für „einen weiteren“ Stimmzettel;
    ob der Ersatz für einen nicht verfügbaren (Abs 2) darunter fällt, sagt der Text nicht: `offen` (*Lesart*). -/
def ausgabe (wahltag : Nat) (fehlt verschrieben verlangt : Bool) : Option Ausgabe :=
  if wahltag < inkrafttreten then none
  else if verschrieben && verlangt then some ⟨true, .ja⟩
  else if fehlt then some ⟨true, .offen⟩
  else some ⟨false, .nein⟩

theorem ohne_verlangen_kein_zweiter (w : Nat) (h : inkrafttreten ≤ w) :
    ausgabe w false true false = some ⟨false, .nein⟩ ∧ ausgabe w false true true = some ⟨true, .ja⟩ ∧
    ausgabe w true false false = some ⟨true, .offen⟩ := by
  have h' : ¬ w < inkrafttreten := by omega
  simp [ausgabe, h']

example : ausgabe (AVG.Fristen.tagNr 2029 6 10) false true true = some ⟨true, .ja⟩ := by decide

/-- Was beim Ausfall eines elektronisch geführten Abstimmungsverzeichnisses zu tun ist (§ 54 Abs 6 Z 6). -/
inductive Ausfallschritt where
  | unterbrechen | rekonstruieren | papierweise
  deriving DecidableEq, Repr

/-- § 54 Abs 6 Z 6: Die Reihenfolge der Schritte bei Ausfall einer EDV-Komponente; ohne Ausfall keine.
    @key 10001436/p54/abs6/z6
    @nicht-modelliert 10001436/p54/abs6/satz1: Einleitungssatz; die Maßgaben stehen in den Ziffern.
    @nicht-modelliert 10001436/p54/abs6/z1: Aufbau nach Muster Anlage 4.
    @nicht-modelliert 10001436/p54/abs6/z2: Speicherort und Vernichtung.
    @nicht-modelliert 10001436/p54/abs6/z3: Ausdruckpflicht je voller Seite, ohne Folge in diesem Gesetz.
    @nicht-modelliert 10001436/p54/abs6/z4: Ausdrucke als Verzeichnis.
    @nicht-modelliert 10001436/p54/abs6/z5: Einsichtsrecht „jederzeit“, ohne Bedingung.
    @nicht-modelliert 10001436/p55: Vermerke in den Verzeichnissen. -/
def ausfallFolge (ausfall : Bool) : List Ausfallschritt :=
  if ausfall then [.unterbrechen, .rekonstruieren, .papierweise] else []

example : ausfallFolge true = [.unterbrechen, .rekonstruieren, .papierweise] ∧ ausfallFolge false = [] := by decide

/-! ## Wahlkartenwähler (§ 56) -/

/-- § 56 Abs 1: Darf ein Wahlkartenwähler zur Stimmabgabe zugelassen werden? Er braucht die Wahlkarte und eine
    Urkunde; bei persönlicher Bekanntheit ohne Urkunde `offen` (*Lesart*, siehe Kopf).
    @key 10001436/p56/abs1/satz1
    @nicht-modelliert 10001436/p56/abs1/satz3: Behandlung der abgenommenen Wahlkarte.
    @nicht-modelliert 10001436/p56/abs3: Annahmepflicht für Briefwahlkarten während der Öffnungszeiten ohne eigene
      Rechnung; den Eingang behandelt `EuWO.Wahlkarte`. -/
def wahlkartenZulassung (wahltag : Nat) (wahlkarte urkunde persoenlichBekannt : Bool) : Option Wertung :=
  if wahltag < inkrafttreten then none
  else if !wahlkarte then some .nein
  else if urkunde then some .ja
  else if persoenlichBekannt then some .offen
  else some .nein

theorem ohne_urkunde (w : Nat) (h : inkrafttreten ≤ w) :
    wahlkartenZulassung w true false false = some .nein ∧ wahlkartenZulassung w true false true = some .offen ∧
    wahlkartenZulassung w true true false = some .ja ∧ wahlkartenZulassung w false true true = some .nein := by
  have h' : ¬ w < inkrafttreten := by omega
  simp [wahlkartenZulassung, h']

/-- Wo der Wahlkartenwähler im Wählerverzeichnis angemerkt wird (§ 56 Abs 1 Satz 2 und Abs 2). -/
structure Vermerk where
  /-- Name am Schluss des Wählerverzeichnisses nachtragen. -/
  amSchlussNachtragen : Bool
  deriving DecidableEq, Repr

/-- § 56 Abs 1 Satz 2 und Abs 2: In der eigenen Wahlbehörde (Abs 2) kein Nachtrag am Schluss; sonst Nachtrag.
    @key 10001436/p56/abs1/satz2
    @key 10001436/p56/abs2 -/
def vermerk (eigeneBehoerde : Bool) : Vermerk := ⟨!eigeneBehoerde⟩

example : (vermerk true).amSchlussNachtragen = false ∧ (vermerk false).amSchlussNachtragen = true ∧
    wahlkartenZulassung (AVG.Fristen.tagNr 2029 6 10) true true false =
      some .ja := by decide

/-! ## Zweifel über die Identität (§ 57) -/

/-- Wer Einspruch erheben will. -/
inductive Einspruchswerber where
  | mitglied | vertrauensperson | wahlzeuge | anwesenderWaehler | sonstige
  deriving DecidableEq, Repr

/-- § 57 Abs 1: Ist der Einspruch gegen die Zulassung zur Stimmabgabe zulässig? Nur wegen Zweifeln über die
    Identität („nur dann“, „aus diesem Grund“), von den genannten Personen und nur, solange die angefochtene Person
    ihre Stimme nicht abgegeben hat.
    @key 10001436/p57/abs1
    @nicht-modelliert 10001436/p57/abs2: Entscheidung vor Fortsetzung, endgültig. -/
def einspruchZulaessig (wahltag : Nat) (w : Einspruchswerber) (wegenIdentitaet schonAbgestimmt : Bool) :
    Option Bool :=
  if wahltag < inkrafttreten then none
  else some (w != .sonstige && wegenIdentitaet && !schonAbgestimmt)

theorem einspruch_nur_vorher (t : Nat) (h : inkrafttreten ≤ t) (w : Einspruchswerber) (g : Bool) :
    einspruchZulaessig t w g true = some false := by
  have h' : ¬ t < inkrafttreten := by omega
  simp [einspruchZulaessig, h']

example : einspruchZulaessig (AVG.Fristen.tagNr 2029 6 10) .wahlzeuge true false = some true ∧
    einspruchZulaessig (AVG.Fristen.tagNr 2029 6 10) .wahlzeuge false false = some false ∧
    einspruchZulaessig (AVG.Fristen.tagNr 2029 6 10) .sonstige true false = some false := by decide

/-! ## Anstalten, Haft und besondere Wahlbehörden (§§ 58 bis 60) -/

/-- § 58 Abs 1 und 2 und § 60: Ist ein besonderer Wahlsprengel für die Einrichtung errichtet, haben die dort
    untergebrachten mobilen Personen mit Behandlungs- oder Pflegebedarf in dessen Wahllokalen zu wählen; dasselbe mit
    Wahlkarte. Für Untergebrachte in Haft gilt nach § 60 „sinngemäß“ dasselbe. Ohne besonderen Sprengel ordnen diese
    Vorschriften nichts an (`none`). Nicht mobile Personen: die Behörde kann sich in den Liegeraum begeben (Abs 3).
    @key 10001436/p58/abs2
    @key 10001436/p60/t1/satz2
    @nicht-modelliert 10001436/p58/abs1/satz1: Befugnis, besondere Sprengel zu errichten; `sprengelErrichtet` ist Eingabe.
    @nicht-modelliert 10001436/p60/t1/satz1: Befugnis, besondere Sprengel in Haftanstalten zu errichten.
    @nicht-modelliert 10001436/p58/abs1/satz2: §§ 39 bis 41 sinngemäß.
    @nicht-modelliert 10001436/p58/abs1/satz3: Entgegennahme von Wahlkartenstimmen Anwesender.
    @nicht-modelliert 10001436/p58/abs3/satz1: Befugnis („kann sich begeben“) ohne eigene Voraussetzung.
    @nicht-modelliert 10001436/p58/abs3/satz2: Unbeobachtetes Ausfüllen.
    @nicht-modelliert 10001436/p58/abs4: Verweis auf die übrigen Vorschriften. -/
def wahlortAnstalt (sprengelErrichtet mobil : Bool) : Option Bool :=
  if sprengelErrichtet && mobil then some true else none

example : wahlortAnstalt true true = some true ∧ wahlortAnstalt true false = none ∧
    wahlortAnstalt false true = none := by decide

/-- § 59 Abs 1: Letzter Tag der Einrichtung besonderer Wahlbehörden.
    @key 10001436/p59/abs1/satz1
    @nicht-modelliert 10001436/p59/abs1/satz2: Zusammensetzung wie die Sprengelwahlbehörde.
    @nicht-modelliert 10001436/p59/abs1/satz4: §§ 39 bis 41 sinngemäß. -/
def besondereBehoerdenBis (wahltag : Nat) : Option Nat :=
  if wahltag < inkrafttreten then none else some (wahltag - 21)

/-- § 59 Abs 1: Besucht die besondere Wahlbehörde den Wahlberechtigten? Voraussetzung ist eine Wahlkarte auf
    Grund eines Antrags nach § 26 Abs 2 (Mobilität oder Freiheitsbeschränkung).
    @key 10001436/p59/abs1/satz1
    @nicht-modelliert 10001436/p59/abs2: Verweis auf § 58 Abs 3 und 4 und Zulässigkeit, Wahlkartenstimmen Anwesender
      entgegenzunehmen (Befugnis).
    @nicht-modelliert 10001436/p59/abs3: Aufbewahrung der Kuverts, Stimmzettelprüfung, Niederschrift.
    @nicht-modelliert 10001436/p59/abs4: Einbeziehung in das Ergebnis einer bestimmten Behörde. -/
def besondereBehoerdeBesucht (wahltag : Nat) (wahlkarteNach26Abs2 : Bool) : Option Bool :=
  if wahltag < inkrafttreten then none else some wahlkarteNach26Abs2

/-- § 59 Abs 1 Satz 3: Wie viele akkreditierte Personen (§ 9a Abs 3) dürfen beisitzen? Höchstens zwei.
    @key 10001436/p59/abs1/satz3 -/
def akkreditierteZulaessig (anzahl : Nat) : Bool := decide (anzahl ≤ 2)

theorem besondere_behoerde_frist (w t : Nat) (h : 21 ≤ w) (ht : besondereBehoerdenBis w = some t) : t + 21 = w := by
  unfold besondereBehoerdenBis at ht
  split at ht
  · cases ht
  · injection ht; omega

example : akkreditierteZulaessig 2 = true ∧ akkreditierteZulaessig 3 = false ∧
    besondereBehoerdenBis (AVG.Fristen.tagNr 2029 6 10) = some (AVG.Fristen.tagNr 2029 5 20) ∧
    besondereBehoerdeBesucht (AVG.Fristen.tagNr 2029 6 10) false = some false := by decide

/-! ## Amtlicher Stimmzettel (§ 61) -/

/-- § 61 Abs 3: Genügt die Größe (in mm)? Mindestens DIN A4.
    @key 10001436/p61/abs3/satz2
    @nicht-modelliert 10001436/p61/abs1: Nur der amtliche Stimmzettel darf übergeben werden.
    @nicht-modelliert 10001436/p61/abs2: Gestaltung.
    @nicht-modelliert 10001436/p61/abs3/satz1: Größe nach der Zahl der Listen.
    @nicht-modelliert 10001436/p61/abs3/satz3-8: Schrift, Farbe und Linien. -/
def groesseGenuegt (breiteMm hoeheMm : Nat) : Bool :=
  decide (210 ≤ min breiteMm hoeheMm ∧ 297 ≤ max breiteMm hoeheMm)

example : groesseGenuegt 210 297 = true ∧ groesseGenuegt 209 297 = false ∧ groesseGenuegt 210 296 = false ∧
    groesseGenuegt 297 210 = true := by decide

/-- § 61 Abs 4: Die erste Reserve in Prozent. -/
def reserveProzent : Nat := 15

/-- § 61 Abs 4: Die weitere Reserve in Prozent. -/
def weitereReserveProzent : Nat := 5

/-- § 61 Abs 4: Spanne der Reservestimmzettel (abgerundet, aufgerundet) zu `prozent` von `wahlberechtigte`; das
    Gesetz regelt keine Rundung. Die erste Reserve ist 15 %, die weitere 5 % für die Bezirksverwaltungsbehörde.
    @key 10001436/p61/abs4/satz1
    @key 10001436/p61/abs4/satz2
    @nicht-modelliert 10001436/p61/abs4/satz3: Empfangsbestätigung.
    @nicht-modelliert 10001436/p61/abs4/satz4: Ausfertigungen der Bestätigung. -/
def reserveSpanne (prozent wahlberechtigte : Nat) : Nat × Nat :=
  (prozent * wahlberechtigte / 100, (prozent * wahlberechtigte + 99) / 100)

/-- Die Spanne ist höchstens ein Stimmzettel breit. -/
theorem reserve_spanne (p n : Nat) :
    (reserveSpanne p n).1 ≤ (reserveSpanne p n).2 ∧ (reserveSpanne p n).2 ≤ (reserveSpanne p n).1 + 1 := by
  simp only [reserveSpanne]; omega

example : reserveSpanne reserveProzent 1000 = (150, 150) ∧ reserveSpanne reserveProzent 1001 = (150, 151) ∧
    reserveSpanne weitereReserveProzent 1001 = (50, 51) := by decide

/-- § 61 Abs 5 und 6: Unbefugte Handlungen mit Stimmzetteln. -/
inductive Stimmzetteltat where
  /-- Unbefugt amtliche oder gleiche oder ähnliche Stimmzettel in Auftrag geben, herstellen, vertreiben oder
      verteilen (Abs 5). -/
  | herstellenOderVerbreiten
  /-- Amtliche, zur Ausgabe bestimmte Stimmzettel unbefugt kennzeichnen (Abs 6). -/
  | kennzeichnen
  deriving DecidableEq, Repr

/-- Folge nach § 61 Abs 5 und 6. -/
inductive Stimmzettelfolge where
  /-- Diese Vorschriften ordnen keine Strafe an. -/
  | keine
  /-- Befugtes Handeln mit gleichen oder ähnlichen Stimmzetteln: nach dem Satzbau offen. -/
  | offen
  /-- Verwaltungsübertretung mit diesem Rahmen. -/
  | strafbar (r : Rahmen)
  deriving DecidableEq, Repr

/-- § 61 Abs 5 und 6: Folge der Tat `t`; `gleichtOderAehnelt`: es sind nicht amtliche, sondern den amtlichen gleiche oder
    ähnliche Stimmzettel. Unbefugt: strafbar. Strenger strafbare Taten sind von Abs 5 nicht erfasst (subsidiär, Abs 6
    verweist auf „Strafe nach Abs. 5“). Befugt: `keine`, außer beim Herstellen oder Verbreiten gleicher oder ähnlicher
    Stimmzettel (**Lesart** offen, ob „unbefugt“ auch sie meint); Abs 6 betrifft nur amtliche Stimmzettel. `none` vor dem
    1. Jänner 2024.
    @key 10001436/p61/abs5/satz1
    @key 10001436/p61/abs6 -/
def stimmzettelStrafe (wahltag : Nat) (t : Stimmzetteltat) (unbefugt gleichtOderAehnelt strengerStrafbar : Bool) :
    Option Stimmzettelfolge :=
  if wahltag < inkrafttreten then none
  else some (if strengerStrafbar then .keine
    else if unbefugt then .strafbar ⟨21800, 14⟩
    else if t == .herstellenOderVerbreiten && gleichtOderAehnelt then .offen
    else .keine)

/-- § 61 Abs 5 Satz 2: Kann ein Verfall ausgesprochen werden? Nur bei unbefugt hergestellten oder gleichenden
    Stimmzetteln (Abs 5), nicht beim Kennzeichnen; es ist eine Befugnis („können“). Die Funktion beurteilt nur den Gegenstand:
    Satz 2 sagt „Hierbei“ und setzt ein Verfahren nach Satz 1 voraus; ob es eines gibt, entscheidet `stimmzettelStrafe`
    (bei befugtem Handeln mit gleichen Stimmzetteln offen).
    @key 10001436/p61/abs5/satz2 -/
def verfallMoeglich (t : Stimmzetteltat) (unbefugtHergestellt gleichtOderAehnelt : Bool) : Bool :=
  t == .herstellenOderVerbreiten && (unbefugtHergestellt || gleichtOderAehnelt)

theorem verfall_nur_bei_abs5 :
    (∀ h g, verfallMoeglich .kennzeichnen h g = false) ∧
    (∀ t, verfallMoeglich t false false = false) ∧
    verfallMoeglich .herstellenOderVerbreiten true false = true ∧
    verfallMoeglich .herstellenOderVerbreiten false true = true := by
  refine ⟨fun h g => by cases h <;> cases g <;> decide, fun t => by cases t <;> decide, by decide, by decide⟩

/-- **Befugt, aber gleich oder ähnlich: offen**; die amtlichen befugt: keine Strafe; der Gegenstand kann in beiden Fällen
    verfallen, wenn es ein Verfahren gibt. -/
theorem stimmzettel_befugt_aehnlich :
    let w := AVG.Fristen.tagNr 2029 6 10
    stimmzettelStrafe w .herstellenOderVerbreiten false true false = some .offen ∧
    stimmzettelStrafe w .herstellenOderVerbreiten false false false = some .keine ∧
    stimmzettelStrafe w .kennzeichnen false true false = some .keine ∧
    stimmzettelStrafe w .herstellenOderVerbreiten false true true = some .keine ∧
    stimmzettelStrafe w .herstellenOderVerbreiten true true false = some (.strafbar ⟨21800, 14⟩) ∧
    stimmzettelStrafe w .herstellenOderVerbreiten true false true = some .keine ∧
    stimmzettelStrafe w .kennzeichnen true false false = some (.strafbar ⟨21800, 14⟩) ∧
    stimmzettelStrafe inkrafttreten .kennzeichnen true false false = some (.strafbar ⟨21800, 14⟩) ∧
    stimmzettelStrafe (inkrafttreten - 1) .kennzeichnen true false false = none ∧
    verfallMoeglich .herstellenOderVerbreiten false true = true := by decide

end AustrianLawLean.EuWO.Stimmabgabe
