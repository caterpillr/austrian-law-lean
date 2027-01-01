import AustrianLawLean.AngG.Aufloesung19
import AustrianLawLean.BAG.Lehrvertrag
import AustrianLawLean.LAG.Betriebsuebergang

/-!
# Landarbeitsgesetz 2021: Lehrverhältnis, Lehrzeit, Lehrvertrag, Pflichten und Beendigung (§§ 266 bis 271 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 266 (`NOR40232885`), § 267 (`NOR40232886`), § 268 (`NOR40232887`), § 269 (`NOR40232888`), § 270 (`NOR40232889`), § 271 (`NOR40232890`).

Zeitliche Geltung: seit 1. Juli 2021 (§ 430 Abs 1). Bis neue Regelungen erlassen werden, bleiben Kollektivverträge über die Lehrlingsentschädigung bestehen (§ 428 Abs 9). Frühere Tage ergeben bei den datumsabhängigen Funktionen `offen`.

Zitate:
* **§ 266 Abs 7 Satz 1:** „Die bzw. der Lehrberechtigte ist verpflichtet, den Lehrling nach Ablauf der Lehrzeit drei Monate im erlernten Beruf weiter zu verwenden (Behaltepflicht).“
* **§ 267 Abs 1 Satz 1:** „Die ersten drei Monate der Lehrzeit gelten als Probezeit, während der das Lehrverhältnis von beiden Teilen ohne Angabe von Gründen jederzeit gelöst werden kann.“
* **§ 268 Abs 3 Satz 1:** „Der Lehrvertrag bedarf zu seiner Gültigkeit der Genehmigung der Land- und forstwirtschaftlichen Lehrlings- und Fachausbildungsstelle.“

## Rechtsprechung

Nicht tragend: Das Modell rechnet nur den Wortlaut. Rechtssätze zu „LAG §N“ (RIS Justiz, abgerufen am 2027-01-01): keine Treffer für §§ 266 bis 271; VwGH und VfGH nicht abgefragt.

## Spannungen

Keine eigene.

## Vergleich mit dem Berufsausbildungsgesetz

Gleich: Probezeit drei Monate, beiderseits ohne Gründe (§ 15 Abs 1 BAG); Behaltepflicht drei Monate, Antrag auf Erlass binnen 14 Tagen und Aufnahmesperre (§ 18 Abs 1 und 3 BAG); Form und Zustimmung beim Lehrvertrag (§ 12 Abs 1 BAG).
Abweichend: Bis 6 Wochen bei lehrgangsmäßiger Berufsschule (§ 15 Abs 1 BAG) gibt es im LAG nicht; die Behaltepflicht wird im LAG nicht halbiert, wenn der Lehrling bei diesem Betrieb höchstens die halbe Lehrzeit zurückgelegt hat (§ 18 Abs 2 BAG); der Lehrvertrag braucht zur Gültigkeit die Genehmigung, während § 12 Abs 7 BAG für Formmängel keine Nichtigkeit anordnet; die Vorlage ist binnen vier Wochen ab Antritt (§ 20 Abs 1 BAG: drei Wochen ab Beginn); mit dem Tod der Lehrberechtigten endet das Lehrverhältnis ohne die Ausnahme des § 14 Abs 2 lit b BAG für einen Ausbilder; ein Lehrzeugnis verlangt § 267 Abs 2 nur nach ordnungsgemäßer Beendigung (§ 16 Abs 1 BAG nach jeder Beendigung).

## Annahmen

* Drei Monate Probezeit beginnen mit dem ersten Lehrtag (mitgezählt); der gleichnamige Tag drei Monate später ist offen.
* ‚Die Kalenderwoche‘ endet am Sonntag.
* Heimlehre: § 268 Abs 5 nimmt nur die Schriftform aus. Abschluss vor Antritt und Zustimmung bei Minderjährigen bleiben; § 272 Abs 2 Satz 3 und § 273 Abs 4 nehmen die Zustimmung dagegen ausdrücklich mit aus.

## Nicht modelliert

* `@nicht-modelliert 20011524/p266/abs1: Begriffsbestimmung`
* `@nicht-modelliert 20011524/p266/abs6: Rücksicht auf Naturalleistungen ohne Maß; der Anspruch auf das Lehrlingseinkommen ist in `lag_gebuehrt``
* `@nicht-modelliert 20011524/p266/abs7/satz2: gerechnet als offen in `lag_behaltepflicht``
* `@nicht-modelliert 20011524/p267/abs1/satz3: Einrechnung der Probezeit in die Lehrzeit, ohne eigene Rechnung`
* `@nicht-modelliert 20011524/p268/abs1/satz1: Begründung durch Vertrag`
* `@nicht-modelliert 20011524/p268/abs3/satz3: Verteilung der Ausfertigungen an Beteiligte und Behörden`
* `@nicht-modelliert 20011524/p268/abs4: Vertrag erlischt mit dem Lehrverhältnis, keine eigene Bedingung`
* `@nicht-modelliert 20011524/p268/abs6: keine Genehmigung des Pflegschaftsgerichts, ohne Bedingung`
* `@nicht-modelliert 20011524/p269: Pflichten des Lehrlings ohne geregelte Rechtsfolge im selben Paragraphen`
* `@nicht-modelliert 20011524/p270/abs1: Ausbildungspflicht, Unterweisung durch geeignete Personen`
* `@nicht-modelliert 20011524/p270/abs3: Anleitung und Hinweis auf Unfallverhütung`
* `@nicht-modelliert 20011524/p270/abs4/satz1: Freizeit für Berufsschule ohne Schmälerung des Entgelts, ohne Bedingung außer der Notwendigkeit`
* `@nicht-modelliert 20011524/p270/abs4/satz2: Anhalten zum Unterrichtsbesuch`
* `@nicht-modelliert 20011524/p270/abs5: Antrag auf Ersatz; § 19c BAG gehört nicht zum LAG`
* `@nicht-modelliert 20011524/p270/abs9: Freizeit für Schülervertretung, soweit Arbeitszeit`
* `@nicht-modelliert 20011524/p271/abs2/satz3: Eintrag in eine geführte Lehrlingsstammrolle`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 266 bis 271 LAG (Lehre: Probezeit, Behaltepflicht, Lehrvertrag, Berufsschule, Beendigung) | `lag_probezeit_grenzen`, `lag_behaltezeit_grenzen`, `lag_lehrvertrag_braucht_genehmigung`, `lag_vorlage_vier_wochen`

namespace AustrianLawLean.LAG.Lehrverhaeltnis

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 266 Abs 2: Kann die Person als Lehrling aufgenommen werden? Geeignet und Schulpflicht erfüllt sind Voraussetzungen; liegt eine nicht vor, nein, sonst offen (Aufnahme ist keine Pflicht).
    @key 20011524/p266/abs2 -/
def lag_alsLehrlingAufnehmbar (geeignet : Wertung) (schulpflichtErfuellt : Bool) : Wertung :=
  if !schulpflichtErfuellt then .nein else match geeignet with
    | .nein => .nein
    | _ => .offen

/-- Wo die Ausbildung stattfindet. -/
inductive Ausbildungsort where
  | lehrbetrieb
  | besondereEinrichtung
  /-- Heimlehre (§ 266 Abs 4). -/
  | elterlicherBetrieb
  deriving DecidableEq, Repr

/-- § 266 Abs 3 und 4: Ist der Ausbildungsort zulässig? Lehrbetrieb und elterlicher Betrieb müssen als Lehrbetrieb anerkannt sein; für besondere Einrichtungen gelten die Berufsausbildungsvorschriften (offen).
    @key 20011524/p266/abs3
    @key 20011524/p266/abs4 -/
def lag_ausbildungsortZulaessig (ort : Ausbildungsort) (anerkannt : Bool) : Wertung :=
  match ort with
  | .besondereEinrichtung => .offen
  | _ => if anerkannt then .ja else .nein

/-- Leistungen an den Lehrling. -/
inductive Leistung where
  | kost
  | wohnung
  | lehrlingseinkommen
  deriving DecidableEq, Repr

/-- § 266 Abs 5 und 6: Gebührt die Leistung? Das Lehrlingseinkommen jedem Lehrling; Kost und Wohnung bei Aufnahme in die Haus- und Familiengemeinschaft, sonst sagt Abs 5 nichts.
    @key 20011524/p266/abs5
    @key 20011524/p266/abs6 -/
def lag_gebuehrt (l : Leistung) (inHausgemeinschaft : Bool) : Wertung :=
  match l with
  | .lehrlingseinkommen => .ja
  | _ => if inHausgemeinschaft then .ja else .offen

/-- § 266 Abs 7: Besteht die Behaltepflicht? Bei einem weiteren Lehrverhältnis (Anschlusslehre) entfällt sie oder wird verkürzt (offen, welches).
    @key 20011524/p266/abs7/satz1
    @key 20011524/p266/abs7/satz2 -/
def lag_behaltepflicht (anschlusslehre : Bool) : Wertung := if anschlusslehre then .offen else .ja

/-- § 266 Abs 7: Läuft die dreimonatige Behaltezeit am `tag`? Sie folgt auf die Lehrzeit (`lehrzeitEnde` letzter Tag); bis dahin und vor dem 1. Juli 2021 ist nichts gesagt.
    @key 20011524/p266/abs7/satz1 -/
def lag_behaltezeitLaeuft (anschlusslehre : Bool) (lehrzeitEnde tag : Datum) : Wertung :=
  if Datum.lt tag ⟨2021, 7, 1⟩ || Datum.le tag lehrzeitEnde then .offen
  else if Datum.le tag (lehrzeitEnde.plusMonate 3) then lag_behaltepflicht anschlusslehre else .nein

/-- § 266 Abs 8 Satz 1: Muss die Stelle die Pflicht erlassen oder die Kündigung bewilligen? Auf Antrag, wenn die Pflicht aus wirtschaftlichen Gründen nicht erfüllbar ist.
    @key 20011524/p266/abs8/satz1 -/
def lag_befreiungZuErteilen (antrag : Bool) (wirtschaftlicheGruende : Wertung) : Wertung :=
  if antrag then wirtschaftlicheGruende else .nein

/-- § 266 Abs 8 Satz 2: Darf nach stattgegebenem Antrag noch kein neuer Lehrling aufgenommen werden? Bis zum Ende der Drei-Monats-Frist. `nein` heißt: Abs 8 sperrt nicht.
    @key 20011524/p266/abs8/satz2 -/
def lag_aufnahmesperre (stattgegeben : Bool) (lehrzeitEnde tag : Datum) : Bool :=
  stattgegeben && Datum.le tag (lehrzeitEnde.plusMonate 3)

/-! ### § 267: Lehrzeit -/

/-- § 267 Abs 1 Satz 1: Kann das Lehrverhältnis am `tag` ohne Angabe von Gründen gelöst werden (beide Teile)? In den ersten drei Monaten; am gleichnamigen Tag danach offen; vor Lehrbeginn und vor dem 1. Juli 2021 offen.
    @key 20011524/p267/abs1/satz1 -/
def lag_probeLoesbar (lehrbeginn tag : Datum) : Wertung :=
  if Datum.lt tag ⟨2021, 7, 1⟩ || Datum.lt tag lehrbeginn then .offen
  else if Datum.le tag (AngG.Aufloesung19.monateLetzterTag lehrbeginn 3) then .ja
  else if Datum.le tag (lehrbeginn.plusMonate 3) then .offen else .nein

/-- § 267 Abs 1 Satz 2: Ist das Lehrverhältnis in die Lehrlingsstammrolle einzutragen? Nach Ablauf der Probezeit, wenn eine geführt wird.
    @key 20011524/p267/abs1/satz2 -/
def lag_stammrolleEintragen (stammrolleGefuehrt probezeitAbgelaufen : Bool) : Bool := stammrolleGefuehrt && probezeitAbgelaufen

/-! ### § 268: Lehrvertrag -/

/-- Die Pflichtangaben des § 268 Abs 1. -/
inductive Angabe where
  | lehrbetriebUndLehrberechtigte
  | lehrlingDaten
  /-- Z 2 letzter Halbsatz: Name und Wohnort der gesetzlichen Vertretung bei Minderjährigen. -/
  | gesetzlicheVertretung
  | lehrberuf
  | abschlussDatumUndDauer
  | pflichten
  | einkommenNaturalienPruefungsgebuehren
  deriving DecidableEq, Repr

/-- § 268 Abs 1 Satz 2: Die Angaben, die der Vertrag enthalten muss.
    @key 20011524/p268/abs1/satz2
    @key 20011524/p268/abs1/z1-6 -/
def lag_pflichtangaben (minderjaehrig : Bool) : List Angabe :=
  [.lehrbetriebUndLehrberechtigte, .lehrlingDaten, .lehrberuf, .abschlussDatumUndDauer, .pflichten, .einkommenNaturalienPruefungsgebuehren]
    ++ (if minderjaehrig then [.gesetzlicheVertretung] else [])

/-- Fehlende Angaben eines Vertrags.
    @key 20011524/p268/abs1/satz2 -/
def lag_fehlendeAngaben (minderjaehrig : Bool) (enthalten : List Angabe) : List Angabe :=
  (lag_pflichtangaben minderjaehrig).filter (fun a => !enthalten.contains a)

/-- Mängel beim Abschluss. -/
inductive Mangel where
  | schriftformFehlt
  | nichtVorAntritt
  | zustimmungFehlt
  | lehranzeigeFehlt
  deriving DecidableEq, Repr

/-- § 268 Abs 2 und 5: Mängel beim Abschluss. Im Regelfall Schriftform, Abschluss vor Antritt und bei Minderjährigen die Zustimmung; bei der Heimlehre entfällt nur die Schriftform, dafür braucht es eine schriftliche Lehranzeige. Eltern, die selbst ausbilden, können als gesetzliche Vertretung zustimmen.
    @key 20011524/p268/abs2/satz1
    @key 20011524/p268/abs2/satz2
    @key 20011524/p268/abs5/satz1
    @key 20011524/p268/abs5/satz2 -/
def lag_abschlussMaengel (heimlehre schriftlich vorAntritt minderjaehrig zustimmung lehranzeige : Bool) : List Mangel :=
  (if heimlehre then (if lehranzeige then [] else [.lehranzeigeFehlt]) else if schriftlich then [] else [.schriftformFehlt]) ++ (if vorAntritt then [] else [.nichtVorAntritt])
    ++ (if minderjaehrig && !zustimmung then [.zustimmungFehlt] else [])

/-- Stand der Genehmigung. -/
inductive Genehmigung where
  | ausstehend
  | erteilt
  | versagt
  deriving DecidableEq, Repr

/-- § 268 Abs 3 Satz 2 und 4: Wie entscheidet die Lehrlingsstelle? Sie genehmigt den entsprechenden und versagt den nicht entsprechenden Vertrag; ist offen, ob er entspricht, ist die Entscheidung unbestimmt.
    @key 20011524/p268/abs3/satz2
    @key 20011524/p268/abs3/satz4 -/
def lag_stellenEntscheidung (entsprichtDemGesetz : Wertung) : Genehmigung :=
  match entsprichtDemGesetz with
  | .ja => .erteilt
  | .nein => .versagt
  | .offen => .ausstehend

/-- § 268 Abs 3 Satz 1: Ist der Lehrvertrag gültig? Ohne Genehmigung nein; mit Genehmigung bleiben andere Mängel möglich (offen).
    @key 20011524/p268/abs3/satz1 -/
def lag_lehrvertragGueltig : Genehmigung → Wertung
  | .erteilt => .offen
  | .ausstehend => .nein
  | .versagt => .nein

/-- § 268 Abs 3 Satz 2: Ist der Vertrag rechtzeitig vorgelegt? Spätestens vier Wochen nach Antritt; ein freier letzter Tag wird nach Art 5 EuFrÜb verschoben. Eine Vorlage vor Antritt ist rechtzeitig. Vor dem 1. Juli 2021 offen.
    @key 20011524/p268/abs3/satz2 -/
def lag_vorlageRechtzeitig (antritt vorlage : Datum) : Wertung :=
  if Datum.lt vorlage ⟨2021, 7, 1⟩ then .offen else Elternkarenz.bisZum (antritt.plusTage 28) vorlage

/-- § 268 Abs 7: Darf der Vertrag vom Muster abweichen? Gibt es ein verordnetes Muster, muss er danach abgefasst sein.
    @key 20011524/p268/abs7/satz1
    @key 20011524/p268/abs7/satz2 -/
def lag_musterEingehalten (musterVerordnet nachMuster : Bool) : Bool := !musterVerordnet || nachMuster

/-! ### § 270: Pflichten der Lehrberechtigten -/

/-- § 270 Abs 2: Ist die Heranziehung zu einer Tätigkeit zulässig? Nur zu mit der Ausbildung vereinbaren Tätigkeiten.
    @key 20011524/p270/abs2 -/
def lag_taetigkeitZulaessig (vereinbarMitAusbildung : Wertung) : Wertung :=
  match vereinbarMitAusbildung with
  | .nein => .nein
  | _ => .offen

/-- Unterkunft während der Berufsschule. -/
inductive Unterkunft where
  | schuelerheim
  | anderesQuartier
  deriving DecidableEq, Repr

/-- § 270 Abs 4 Satz 3 und 4: Internatskosten, die die Lehrberechtigten tragen (Cent). Im Schülerheim die Kosten dort; bei anderem Quartier die beim Schülerheim entstehenden Kosten (`heimKosten`), sofern das Quartier mindestens so viel kostet; kostet es weniger, ist das offen (`none`).
    @key 20011524/p270/abs4/satz3
    @key 20011524/p270/abs4/satz4 -/
def lag_internatskostenCent (u : Unterkunft) (tatsaechlich heimKosten : Nat) : Option Nat :=
  match u with
  | .schuelerheim => some tatsaechlich
  | .anderesQuartier => if heimKosten ≤ tatsaechlich then some heimKosten else none

/-- § 270 Abs 6: Auf die wöchentliche Arbeitszeit angerechnete Minuten: Betriebsarbeit und Unterrichtszeit in der Pflichtschule.
    @key 20011524/p270/abs6 -/
def lag_anzurechnendeMinuten (betriebMinuten unterrichtMinuten : Nat) : Nat := betriebMinuten + unterrichtMinuten

/-- § 270 Abs 7 Z 1: Zählende Pausenminuten der Berufsschule (ohne Mittagspause). `none`: Mittagspause länger als alle Pausen.
    @key 20011524/p270/abs7/satz1
    @key 20011524/p270/abs7/z1 -/
def lag_pausenMinuten (allePausen mittagspause : Nat) : Option Nat :=
  if mittagspause ≤ allePausen then some (allePausen - mittagspause) else none

/-- § 270 Abs 7 Z 2: Einrechenbare Unterrichtsstunden aus Freigegenständen und unverbindlichen Übungen, höchstens zwei. Förderunterricht und Schulveranstaltungen sind daneben einzurechnen (nicht begrenzt).
    @key 20011524/p270/abs7/z2 -/
def lag_freigegenstandStunden (besucht : Nat) : Nat := min besucht 2

/-- Art des entfallenen Unterrichts nach § 270 Abs 7 Z 3. -/
inductive Entfall where
  /-- Saisonmäßige Berufsschule: einzelne Stunden an einem Schultag. -/
  | stundenAmSchultag
  /-- Lehrgangsmäßige Berufsschule: Unterricht an so vielen aufeinanderfolgenden Werktagen. -/
  | werktage (anzahl : Nat)
  deriving DecidableEq, Repr

/-- § 270 Abs 7 Z 3: Ist der entfallene Unterricht einzurechnen? Wenn wegen Weg- und Betriebszeit der Besuch des Betriebs nicht zumutbar ist, und bei Lehrgängen höchstens zwei Werktage; sonst sagt die Aufzählung nichts.
    @key 20011524/p270/abs7/z3 -/
def lag_entfallEinzurechnen (e : Entfall) (betriebsbesuchZumutbar : Wertung) : Wertung :=
  match e with
  | .stundenAmSchultag => betriebsbesuchZumutbar.nicht
  | .werktage n => if 1 ≤ n ∧ n ≤ 2 then betriebsbesuchZumutbar.nicht else .offen

/-- Zeitraum, in dem die Prüfung stattfindet. -/
inductive Zeitraum where
  | lehrzeit
  | behaltepflicht
  | sonst
  deriving DecidableEq, Repr

/-- Art der Prüfung. -/
inductive Pruefung where
  | facharbeiterErstmalig
  | facharbeiterWiederholung
  | zwischenpruefung
  deriving DecidableEq, Repr

/-- § 270 Abs 8 Satz 1: Ist Zeit unter Fortzahlung freizugeben? Während Lehrzeit und Behaltepflicht für die erste Facharbeiterprüfung und die vorgesehenen Zwischenprüfungen; sonst sagt der Satz nichts.
    @key 20011524/p270/abs8/satz1 -/
def lag_pruefungsfreistellung (z : Zeitraum) (p : Pruefung) : Wertung :=
  match z, p with
  | .sonst, _ => .offen
  | _, .facharbeiterWiederholung => .offen
  | _, _ => .ja

/-- § 270 Abs 8 Satz 2: Sind die Kosten der Prüfungstaxe zu ersetzen? Beim ersten Antritt zur Facharbeiterprüfung während Lehrzeit oder Behaltepflicht.
    @key 20011524/p270/abs8/satz2 -/
def lag_pruefungstaxeErsatz (z : Zeitraum) (p : Pruefung) : Wertung :=
  match z, p with
  | .lehrzeit, .facharbeiterErstmalig => .ja
  | .behaltepflicht, .facharbeiterErstmalig => .ja
  | _, _ => .offen

/-- Anlass einer Verständigung nach § 270 Abs 10. -/
inductive Anlass where
  | wichtigesVorkommnis
  | erkrankung
  | endigung
  deriving DecidableEq, Repr

/-- Wer zu verständigen ist. -/
inductive Zielperson where
  | eltern
  | lehrling
  deriving DecidableEq, Repr

/-- § 270 Abs 10: Wer ist zu verständigen? Eltern oder Erziehungsberechtigte Minderjähriger (bei Erkrankung nur bei Aufnahme in die Hausgemeinschaft), beim Eintritt der Endigung (schriftlich) auch der Lehrling jeden Alters.
    @key 20011524/p270/abs10
    @key 20011524/p270/abs10/z1
    @key 20011524/p270/abs10/z2
    @key 20011524/p270/abs10/z3
    @key 20011524/p270/abs10/satz1 -/
def lag_zuVerstaendigen (a : Anlass) (minderjaehrig inHausgemeinschaft : Bool) : List Zielperson :=
  match a with
  | .wichtigesVorkommnis => if minderjaehrig then [.eltern] else []
  | .erkrankung => if minderjaehrig && inHausgemeinschaft then [.eltern] else []
  | .endigung => (if minderjaehrig then [.eltern] else []) ++ [.lehrling]

/-! ### § 271: Beendigung -/

/-- Die Beendigungsfälle des § 271 Abs 1. -/
inductive Beendigung where
  | ablauf
  | todEinesTeils
  | unmoeglichkeit
  | probezeit
  | wichtigerGrund
  | einvernehmlich
  | kuendigung
  | ausserordentlich
  | aufloesungLehrbetrieb
  | verlustAusbildungsrecht
  | vorzeitigePruefung
  deriving DecidableEq, Repr

/-- § 271 Abs 1: Endet das Lehrverhältnis in diesem Fall ohne eigene Auflösungserklärung eines Teils? Lösung in der Probezeit, aus wichtigem Grund, einvernehmlich, durch Kündigung und der Ausbildungsübertritt brauchen eine Erklärung; die übrigen sechs Fälle nennt das Gesetz ohne eine solche.
    @key 20011524/p271/abs1
    @key 20011524/p271/abs1/z1-11 -/
def lag_endetOhneErklaerung : Beendigung → Bool
  | .ablauf | .todEinesTeils | .unmoeglichkeit | .aufloesungLehrbetrieb | .verlustAusbildungsrecht | .vorzeitigePruefung => true
  | .probezeit | .wichtigerGrund | .einvernehmlich | .kuendigung | .ausserordentlich => false

/-- § 271 Abs 1 Z 11: Letzter Tag der Lehrzeit nach vorzeitig bestandener Facharbeiterprüfung: der Sonntag der Kalenderwoche der Prüfung, aber nicht später als das vereinbarte Ende (`regulaeresEnde`, Z 1).
    @key 20011524/p271/abs1/z11 -/
def lag_lehrzeitEndeNachPruefung (bestanden regulaeresEnde : Datum) : Datum :=
  let sonntag := bestanden.plusTage (6 - bestanden.wochentag)
  if Datum.lt regulaeresEnde sonntag then regulaeresEnde else sonntag

/-- § 267 Abs 2: Ist ein Zeugnis auszustellen? Nach ordnungsgemäßer Beendigung der Lehrzeit (Ablauf oder Prüfung); nach anderer Beendigung sagt § 267 Abs 2 nichts.
    @key 20011524/p267/abs2 -/
def lag_zeugnisNachP267 : Beendigung → Wertung
  | .ablauf => .ja
  | .vorzeitigePruefung => .ja
  | _ => .offen

/-- Wer die Beendigung anzeigt. -/
inductive Anzeigende where
  | lehrberechtigte
  | lehrlingOderVertretung
  deriving DecidableEq, Repr

/-- § 271 Abs 2 Satz 1 und 2: Wer hat die Beendigung unverzüglich anzuzeigen? Die Lehrberechtigten, bei deren Tod der Lehrling oder die gesetzliche Vertretung.
    @key 20011524/p271/abs2/satz1
    @key 20011524/p271/abs2/satz2 -/
def lag_anzeigepflichtig (todDerLehrberechtigten : Bool) : Anzeigende :=
  if todDerLehrberechtigten then .lehrlingOderVertretung else .lehrberechtigte

/-! ## Sätze -/

/-- Probezeit: erster Tag bis zum Tag vor dem gleichnamigen Tag drei Monate später. -/
theorem lag_probezeit_grenzen :
    lag_probeLoesbar ⟨2027, 3, 15⟩ ⟨2027, 3, 14⟩ = .offen ∧ lag_probeLoesbar ⟨2027, 3, 15⟩ ⟨2027, 3, 15⟩ = .ja ∧
    lag_probeLoesbar ⟨2027, 3, 15⟩ ⟨2027, 6, 14⟩ = .ja ∧ lag_probeLoesbar ⟨2027, 3, 15⟩ ⟨2027, 6, 15⟩ = .offen ∧
    lag_probeLoesbar ⟨2027, 3, 15⟩ ⟨2027, 6, 16⟩ = .nein ∧ lag_probeLoesbar ⟨2027, 1, 31⟩ ⟨2027, 4, 30⟩ = .ja ∧
    lag_probeLoesbar ⟨2021, 6, 1⟩ ⟨2021, 6, 30⟩ = .offen ∧ lag_probeLoesbar ⟨2021, 7, 1⟩ ⟨2021, 7, 1⟩ = .ja ∧
    lag_stammrolleEintragen true true = true ∧ lag_stammrolleEintragen true false = false ∧
    lag_stammrolleEintragen false true = false := by decide +kernel

/-- Behaltezeit: drei Monate nach der Lehrzeit, bei Anschlusslehre offen. -/
theorem lag_behaltezeit_grenzen :
    lag_behaltezeitLaeuft false ⟨2027, 6, 30⟩ ⟨2027, 6, 30⟩ = .offen ∧
    lag_behaltezeitLaeuft false ⟨2027, 6, 30⟩ ⟨2027, 7, 1⟩ = .ja ∧
    lag_behaltezeitLaeuft false ⟨2027, 6, 30⟩ ⟨2027, 9, 30⟩ = .ja ∧
    lag_behaltezeitLaeuft false ⟨2027, 6, 30⟩ ⟨2027, 10, 1⟩ = .nein ∧
    lag_behaltezeitLaeuft true ⟨2027, 6, 30⟩ ⟨2027, 7, 1⟩ = .offen ∧
    lag_behaltezeitLaeuft false ⟨2021, 5, 31⟩ ⟨2021, 6, 30⟩ = .offen ∧
    lag_behaltezeitLaeuft false ⟨2021, 5, 31⟩ ⟨2021, 7, 1⟩ = .ja ∧ lag_behaltepflicht false = .ja ∧
    lag_behaltepflicht true = .offen ∧ lag_befreiungZuErteilen true .ja = .ja ∧ lag_befreiungZuErteilen true .nein = .nein ∧
    lag_befreiungZuErteilen false .ja = .nein ∧ lag_aufnahmesperre true ⟨2027, 6, 30⟩ ⟨2027, 9, 30⟩ = true ∧
    lag_aufnahmesperre true ⟨2027, 6, 30⟩ ⟨2027, 10, 1⟩ = false ∧ lag_aufnahmesperre false ⟨2027, 6, 30⟩ ⟨2027, 7, 1⟩ = false := by
  decide +kernel

/-- Aufnahme, Ausbildungsort und Leistungen. -/
theorem lag_aufnahme_und_leistungen :
    lag_alsLehrlingAufnehmbar .ja false = .nein ∧ lag_alsLehrlingAufnehmbar .nein true = .nein ∧
    lag_alsLehrlingAufnehmbar .ja true = .offen ∧ lag_ausbildungsortZulaessig .elterlicherBetrieb false = .nein ∧
    lag_ausbildungsortZulaessig .elterlicherBetrieb true = .ja ∧ lag_ausbildungsortZulaessig .lehrbetrieb true = .ja ∧
    lag_ausbildungsortZulaessig .besondereEinrichtung true = .offen ∧ lag_gebuehrt .kost false = .offen ∧
    lag_gebuehrt .wohnung true = .ja ∧ lag_gebuehrt .lehrlingseinkommen false = .ja := by decide

/-- Der Lehrvertrag wird erst mit der Genehmigung gültig, anders als der Formmangel im gewerblichen Bereich. -/
theorem lag_lehrvertrag_braucht_genehmigung :
    lag_lehrvertragGueltig .ausstehend = .nein ∧ lag_lehrvertragGueltig .versagt = .nein ∧
    lag_lehrvertragGueltig .erteilt = .offen ∧ BAG.Lehrvertrag.formmangelFolge = .keineNichtigkeit ∧
    lag_stellenEntscheidung .ja = .erteilt ∧ lag_stellenEntscheidung .nein = .versagt ∧
    lag_stellenEntscheidung .offen = .ausstehend := by decide

/-- Abschlussmängel: Form, Zeitpunkt, Zustimmung; Heimlehre mit Lehranzeige. -/
theorem lag_abschluss_maengel :
    lag_abschlussMaengel false false false true false true = [.schriftformFehlt, .nichtVorAntritt, .zustimmungFehlt] ∧
    lag_abschlussMaengel false true true false false false = [] ∧ lag_abschlussMaengel false true true true true false = [] ∧
    lag_abschlussMaengel true false true true true true = [] ∧
    lag_abschlussMaengel true false true false false false = [.lehranzeigeFehlt] ∧
    lag_abschlussMaengel true false false true false true = [.nichtVorAntritt, .zustimmungFehlt] ∧
    lag_fehlendeAngaben false (lag_pflichtangaben false) = [] ∧
    lag_fehlendeAngaben true (lag_pflichtangaben false) = [.gesetzlicheVertretung] ∧
    (lag_pflichtangaben true).length = 7 ∧ lag_musterEingehalten true false = false ∧
    lag_musterEingehalten false false = true ∧ lag_musterEingehalten true true = true := by decide

/-- Vorlage binnen vier Wochen: Antritt 1. März 2027, letzter Tag 29. März (Ostermontag), also 30. März. -/
theorem lag_vorlage_vier_wochen :
    lag_vorlageRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ = .ja ∧ lag_vorlageRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = .nein ∧
    lag_vorlageRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ = .ja ∧ lag_vorlageRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 6, 29⟩ = .ja ∧
    lag_vorlageRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 6, 30⟩ = .nein ∧ lag_vorlageRechtzeitig ⟨2021, 6, 1⟩ ⟨2021, 6, 30⟩ = .offen := by
  decide +kernel

/-- Berufsschule: Tätigkeit, Internatskosten, Anrechnung. -/
theorem lag_berufsschule :
    lag_taetigkeitZulaessig .nein = .nein ∧ lag_taetigkeitZulaessig .ja = .offen ∧
    lag_internatskostenCent .schuelerheim 30000 40000 = some 30000 ∧
    lag_internatskostenCent .anderesQuartier 50000 40000 = some 40000 ∧
    lag_internatskostenCent .anderesQuartier 40000 40000 = some 40000 ∧
    lag_internatskostenCent .anderesQuartier 39999 40000 = none ∧ lag_anzurechnendeMinuten 1920 480 = 2400 ∧
    lag_pausenMinuten 90 60 = some 30 ∧ lag_pausenMinuten 60 60 = some 0 ∧ lag_pausenMinuten 30 60 = none ∧
    lag_freigegenstandStunden 1 = 1 ∧ lag_freigegenstandStunden 3 = 2 ∧
    lag_entfallEinzurechnen .stundenAmSchultag .nein = .ja ∧ lag_entfallEinzurechnen .stundenAmSchultag .ja = .nein ∧
    lag_entfallEinzurechnen (.werktage 2) .nein = .ja ∧ lag_entfallEinzurechnen (.werktage 3) .nein = .offen ∧
    lag_entfallEinzurechnen (.werktage 0) .nein = .offen ∧ lag_entfallEinzurechnen (.werktage 1) .ja = .nein := by decide

/-- Prüfungen: Freistellung und Taxe. -/
theorem lag_pruefungen :
    lag_pruefungsfreistellung .lehrzeit .facharbeiterErstmalig = .ja ∧
    lag_pruefungsfreistellung .behaltepflicht .zwischenpruefung = .ja ∧
    lag_pruefungsfreistellung .sonst .facharbeiterErstmalig = .offen ∧
    lag_pruefungsfreistellung .lehrzeit .facharbeiterWiederholung = .offen ∧
    lag_pruefungstaxeErsatz .lehrzeit .facharbeiterErstmalig = .ja ∧
    lag_pruefungstaxeErsatz .behaltepflicht .facharbeiterErstmalig = .ja ∧
    lag_pruefungstaxeErsatz .sonst .facharbeiterErstmalig = .offen ∧
    lag_pruefungstaxeErsatz .lehrzeit .zwischenpruefung = .offen := by decide

/-- Verständigung und Anzeige. -/
theorem lag_verstaendigung :
    lag_zuVerstaendigen .wichtigesVorkommnis true false = [.eltern] ∧ lag_zuVerstaendigen .wichtigesVorkommnis false true = [] ∧
    lag_zuVerstaendigen .erkrankung true true = [.eltern] ∧ lag_zuVerstaendigen .erkrankung true false = [] ∧
    lag_zuVerstaendigen .erkrankung false true = [] ∧ lag_zuVerstaendigen .endigung false false = [.lehrling] ∧
    lag_zuVerstaendigen .endigung true false = [.eltern, .lehrling] ∧
    lag_anzeigepflichtig true = .lehrlingOderVertretung ∧ lag_anzeigepflichtig false = .lehrberechtigte := by decide

/-- Ende nach bestandener Prüfung am Sonntag der Woche; Zeugnis nach ordnungsgemäßem Ende. -/
theorem lag_ende_und_zeugnis :
    lag_lehrzeitEndeNachPruefung ⟨2027, 6, 7⟩ ⟨2027, 8, 31⟩ = ⟨2027, 6, 13⟩ ∧
    lag_lehrzeitEndeNachPruefung ⟨2027, 6, 13⟩ ⟨2027, 8, 31⟩ = ⟨2027, 6, 13⟩ ∧
    lag_lehrzeitEndeNachPruefung ⟨2027, 6, 7⟩ ⟨2027, 6, 10⟩ = ⟨2027, 6, 10⟩ ∧
    lag_zeugnisNachP267 .ablauf = .ja ∧ lag_zeugnisNachP267 .vorzeitigePruefung = .ja ∧
    lag_zeugnisNachP267 .wichtigerGrund = .offen ∧
    [Beendigung.ablauf, .todEinesTeils, .unmoeglichkeit, .aufloesungLehrbetrieb, .verlustAusbildungsrecht, .vorzeitigePruefung].all lag_endetOhneErklaerung = true ∧
    [Beendigung.probezeit, .wichtigerGrund, .einvernehmlich, .kuendigung, .ausserordentlich].any lag_endetOhneErklaerung = false := by
  decide +kernel

/-- Alle Pflichtangaben und der erste Tag des Gesetzes. -/
theorem lag_grenzen_lehrvertrag :
    lag_pflichtangaben false = [.lehrbetriebUndLehrberechtigte, .lehrlingDaten, .lehrberuf, .abschlussDatumUndDauer, .pflichten, .einkommenNaturalienPruefungsgebuehren] ∧
    lag_vorlageRechtzeitig ⟨2021, 7, 1⟩ ⟨2021, 7, 1⟩ = .ja := by decide +kernel

end AustrianLawLean.LAG.Lehrverhaeltnis
