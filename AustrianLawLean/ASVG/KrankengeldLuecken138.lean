import AustrianLawLean.ASVG.Krankengeld
import AustrianLawLean.ASVG.Wochengeld
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.Grundlagen.Wertung

/-!
# Krankengeld: Ausschlüsse, Höchstdauer, neuer Anspruch, Versagung, Ruhen (§§ 138 bis 143 ASVG, Ergänzung)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 138 (`NOR40276435`), § 139
(`NOR40276436`), § 140 (`NOR12093624`), § 141 (`NOR40188781`), § 142 (`NOR40034240`), § 143 (`NOR40206228`). Die Vorfassungen der
§§ 138 und 139, die das RIS für den 31. Dezember 2025 führt, unterscheiden sich nur in Schreibweisen (‚Rente‘ und ‚Pension‘). Die
Grundregeln zu Höhe, Höchstdauer 26 und 52 Wochen und Ruhen wegen Entgeltfortzahlung und Meldung stehen in `ASVG/Krankengeld`; hier
folgen die dort offen gebliebenen Absätze.

Zitate:
* **§ 138 Abs 2 ASVG** (Anfang): „Vom Anspruch auf Krankengeld sind ausgeschlossen: a) Lehrlinge ohne Entgelt,“
* **§ 138 Abs 3 ASVG:** „haben den Beginn der Arbeitsunfähigkeit infolge Krankheit dem Versicherungsträger innerhalb einer Woche zu
  melden. Die Meldung der Arbeitsunfähigkeit durch den behandelnden Arzt oder durch eine Krankenanstalt ist der Meldung durch den
  Anspruchsberechtigten gleichzuhalten.“
* **§ 139 Abs 2a ASVG:** „ist Krankengeld in der zuletzt bezogenen Höhe ab dessen Antragstellung beim Krankenversicherungsträger und
  längstens bis zur rechtskräftigen Beendigung des Verfahrens vor den ordentlichen Gerichten zu gewähren, jedoch nur solange die
  Arbeitsunfähigkeit infolge Krankheit andauert.“
* **§ 139 Abs 3 ASVG:** „so werden die Anspruchszeiten für diese Krankheitsfälle zur Feststellung der Höchstdauer zusammengerechnet; die
  neuerliche mit Arbeitsunfähigkeit verbundene Erkrankung gilt als Fortsetzung der vorausgegangenen Erkrankung.“
* **§ 139 Abs 4 ASVG:** „wenn der Erkrankte in der Zwischenzeit durch mindestens 13 Wochen in einer den Anspruch auf Krankengeld
  eröffnenden gesetzlichen Krankenversicherung oder durch mindestens 52 Wochen in einer sonstigen gesetzlichen Krankenversicherung
  versichert war.“
* **§ 139 Abs 6 ASVG:** „die versicherte Person sechs Wochen vor Ablauf der Höchstdauer des Krankengeldanspruches über den
  bevorstehenden Wegfall dieses Anspruches und die sozialversicherungsrechtlichen Möglichkeiten in der Folge zu informieren.“
* **§ 140 ASVG:** „sind auf die Höchstdauer gemäß § 139 anzurechnen.“
* **§ 141 Abs 5 ASVG:** „im Ausmaß von 106,39 € (Anm. 2) für den Kalendermonat. Für den Kalendertag gebührt der dreißigste Teil dieses
  Betrages.“
* **§ 142 Abs 1 ASVG:** „Das Krankengeld gebührt nicht für die Dauer der Arbeitsunfähigkeit infolge einer Krankheit,“ „die sich der
  (die) Versicherte durch schuldhafte Beteiligung an einem Raufhandel zugezogen hat, sofern er (sie) nach § 91 StGB rechtskräftig
  verurteilt wurde, oder“ „die sich als unmittelbare Folge von Trunkenheit oder Missbrauch von Suchtgiften erweist.“
* **§ 142 Abs 2 ASVG:** „die Hälfte des Krankengeldes, das dem Versicherten gebührt hätte.“
* **§ 143 Abs 1 ASVG:** „5. solange der Versicherte Zivildienst im Sinne des Zivildienstgesetzes leistet;“ „ab dem 13. Monat des
  Ausbildungsdienstes;“ „in der Höhe des Pflegekarenzgeldes nach § 21c des Bundespflegegeldgesetzes;“ „solange dem/der Versicherten ein
  Wiedereingliederungsgeld (§ 143d) gebührt.“
* **§ 143 Abs 6 ASVG:** „Der Versicherungsträger kann verfügen, daß das Krankengeld auf Dauer oder für eine bestimmte Zeit zur Gänze oder
  teilweise ruht,“ „in allen diesen Fällen, wenn der Versicherte vorher auf die Folgen seines Verhaltens schriftlich hingewiesen worden
  ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz) abgefragt am 28. Dezember 2026 (‚ASVG §140‘: 1 Treffer, ‚ASVG §142‘: 6 Treffer, alle gelesen). Zu einer Alkoholkrankheit
als Ursache: Suche ‚Alkoholkrankheit 142 Abs 1 ASVG Trunkenheit‘ in den Rechtssätzen 0 Treffer, ‚Alkoholkrankheit Krankengeld‘ in den
Entscheidungstexten 2 Treffer (ein privater Versicherungsfall und ein Urteil eines Landesgerichts, nicht zu § 142 herangezogen). VwGH und
VfGH nicht abgefragt.
* **OGH RS0116230** (`ECLI:AT:OGH0002:2002:RS0116230`): »Unter Trunkenheit ist nach Rechtsprechung und Lehre ein Zustand zu verstehen, in dem eine Person nach Genuss von alkoholischen Getränken in ihrem Bewusstsein getrübt ist. Auf das Überschreiten eines bestimmten Blutalkoholwerts kommt es hiebei nicht an.«
* **OGH RS0083743** (`ECLI:AT:OGH0002:1966:RS0083743`): »Nur ein unmittelbarer Zusammenhang zwischen der Alkoholisierung des Verletzten und der Verletzung reicht aus, um den Sozialversicherungsträger von der Leistung zu befreien.«
* **OGH RS0083744** (`ECLI:AT:OGH0002:1994:RS0083744`): »Verletzungen, die typischerweise aus Trunkenheit folgen, führen zum Leistungsausschluss nach § 142 Abs 1 ASVG, ebenso wie ein Fenstersturz infolge einer kokaininduzierten wahnhaften Störung.«
* **OGH RS0083965** (`ECLI:AT:OGH0002:1994:RS0083965`): »In einem solchen Fall entsteht trotz Erfüllung sämtlicher Tatbestandsmerkmale überhaupt kein Leistungsanspruch des sonst Leistungsberechtigten.«

## Befunde

* **Ausschluss je Versicherung (`asvg_zweite_versicherung_rettet`):** Die Ausschlüsse nach § 138 Abs 2 treffen die Person in dieser
  Versicherung; wer daneben eine Versicherung ohne Ausschlussgrund hat, ist damit nicht ausgeschlossen.
* **Neuer Anspruch (`asvg_sperre_abs4_mischung`):** Zeiten einer sonstigen Krankenversicherung zählen zu einem Viertel; das ist dieselbe
  Grenze wie die 52 Wochen allein.
* **Versagung (`asvg_raufhandel_nur_mit_verurteilung`):** Der Raufhandel schadet nur bei rechtskräftiger Verurteilung nach § 91 StGB.
  § 142 spricht nur vom Krankengeld; die Krankenbehandlung berührt er nicht. Für Entgeltfortzahlung gelten eigene Regeln (§ 2 EFZG, § 8
  AngG: vorsätzlich oder grob fahrlässig herbeigeführt).

## Annahmen und Lesarten

* 13 Wochen sind 91 Tage, 52 Wochen 364 Tage.
* Ob eine Krankheit unmittelbare Folge von Trunkenheit oder Suchtgiftmissbrauch ist, ist Bewertung. Bei einer Alkoholkrankheit als
  eigener Krankheit ist sie offen zu halten: Der Text nennt Trunkenheit, nicht die Sucht.
* Wann die Höchstdauer ‚abgelaufen‘ ist, sagt der Aufrufer (Berechnung in `ASVG/Krankengeld`).

Keine Rechtsauskunft. Siehe README.

## Nicht zugeordnete Stellen

* @nicht-modelliert 10008147/p139/abs2: Verlängerung der Höchstdauer durch die Satzung bis 78 Wochen; die Satzungen sind nicht erfasst.
* @nicht-modelliert 10008147/p139/abs5: Ein Pensions- oder Rentenanspruch berührt die Höchstdauer nicht; keine Rechnung.
* @nicht-modelliert 10008147/p141/abs4: Deckel von 75 v. H. für das um Satzungszuschläge erhöhte Krankengeld; die Zuschläge selbst werden nicht gerechnet.
* @nicht-modelliert 10008147/p143/abs1/z4: Ruhen während eines Übergangsgeldes (§§ 199, 306); ohne eigene Rechnung.
* @nicht-modelliert 10008147/p138/abs1/satz2: Nichtanwendung eines Satzes des § 122 Abs 2 Z 2 (Schutzfrist); siehe § 122.
* @nicht-modelliert 10008147/p139/abs2a/satz2: Ersatz zwischen den Versicherungsträgern bei rückwirkender Pension; Geldfluss zwischen Trägern.
* @nicht-modelliert 10008147/p139/abs6/satz2: Übermittlung der Abschrift an den Pensionsversicherungsträger; Verwaltungsablauf.
* @nicht-modelliert 10008147/p143/abs2/satz3: Anmerkung über den aufgehobenen Abs 3.
-/

-- Modultabelle: §§ 138 bis 143 ASVG (Ausschlüsse, Höchstdauer, neuer Anspruch, Versagung, Ruhen), OGH RS0116230, RS0083743, RS0083744 | `asvg_zweite_versicherung_rettet`, `asvg_sperre_abs4_mischung`, `asvg_raufhandel_nur_mit_verurteilung`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.KrankengeldLuecken138

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Alle Voraussetzungen zugleich. -/
private def alle (ws : List Wertung) : Wertung := ws.foldl und ja

/-! ## § 138: Ausschlüsse und Meldung -/

/-- § 138 Abs 2: Für jede Versicherung die Liste der zutreffenden Ausschlussgründe (lit a bis j; die Buchstaben wie in
    `ASVG/Wochengeld`, das auf sie verweist). Ergibt `nein`, wenn jede genannte Versicherung einen Ausschlussgrund hat; gibt es eine ohne,
    ist über den Anspruch damit noch nicht entschieden (`offen`), ebenso ohne Angabe. Die zehn Gründe:
    @key 10008147/p138/abs2/satz1
    @key 10008147/p138/abs2/lita
    @key 10008147/p138/abs2/litb
    @key 10008147/p138/abs2/litc
    @key 10008147/p138/abs2/litd
    @key 10008147/p138/abs2/lite
    @key 10008147/p138/abs2/litf
    @key 10008147/p138/abs2/litg
    @key 10008147/p138/abs2/lith
    @key 10008147/p138/abs2/liti
    @key 10008147/p138/abs2/litj -/
def anspruchAusVersicherungen (versicherungen : List (List Wochengeld.Ausschluss)) : Wertung :=
  if versicherungen.isEmpty then offen
  else if versicherungen.all (fun g => !g.isEmpty) then nein
  else offen

theorem asvg_alle_ausgeschlossen_nein :
    anspruchAusVersicherungen [[.litA]] = nein ∧ anspruchAusVersicherungen [[.litC], [.litF, .litG]] = nein ∧
    anspruchAusVersicherungen [] = offen := by decide

theorem asvg_zweite_versicherung_rettet :
    anspruchAusVersicherungen [[.litC], []] = offen ∧ anspruchAusVersicherungen [[.litC], []] ≠ nein := by decide

/-- § 138 Abs 3 Satz 1: Anspruchsberechtigte nach Abs 1, die Pflichtmitglieder der Tierärztekammern und der Österreichischen
    Dentistenkammer sind, melden den Beginn der Arbeitsunfähigkeit innerhalb einer Woche (das sagt Abs 3 für sie; die allgemeine
    Meldung regelt § 143 Abs 1 Z 1). Bis zum siebten Tag nach dem Beginn: `ja`. Fällt dieser auf einen freien Tag, ist eine Meldung bis
    zum nächsten Werktag nicht sicher rechtzeitig (`offen`, wie in `Krankengeld.tagesErgebnis`). Satz 2: Die Meldung durch behandelnden
    Arzt oder Krankenanstalt steht der eigenen gleich; `eigene` und `fremde` sind die Meldetage.
    @key 10008147/p138/abs3/satz1
    @key 10008147/p138/abs3/satz2 -/
def meldungRechtzeitig (beginn : Datum) (eigene fremde : Option Datum) : Wertung :=
  let letzter := beginn.plusTage 7
  let pruefe : Option Datum → Wertung := fun
    | some d => match inFrist argKalender letzter d with
      | ja => if letzter.lt d then offen else ja
      | w => w
    | none => nein
  oder (pruefe eigene) (pruefe fremde)

theorem asvg_meldung_woche_und_arzt :
    meldungRechtzeitig ⟨2026, 6, 1⟩ (some ⟨2026, 6, 8⟩) none = ja ∧
    meldungRechtzeitig ⟨2026, 6, 1⟩ none (some ⟨2026, 6, 8⟩) = ja ∧
    meldungRechtzeitig ⟨2026, 6, 1⟩ (some ⟨2026, 6, 9⟩) none = nein ∧
    meldungRechtzeitig ⟨2026, 5, 30⟩ (some ⟨2026, 6, 6⟩) none = ja ∧
    meldungRechtzeitig ⟨2026, 5, 30⟩ (some ⟨2026, 6, 8⟩) none = offen ∧
    meldungRechtzeitig ⟨2026, 5, 30⟩ (some ⟨2026, 6, 9⟩) none = nein ∧
    meldungRechtzeitig ⟨2026, 6, 1⟩ none none = nein := by decide +kernel

/-- Der Tag (gezählt ab Beginn = Tag 1), bis zu dem eine Meldung nach Verschiebung eines freien achten Tages noch nicht sicher
    verspätet ist: der Wert für `Krankengeld.Versicherter.verschobenBis`. -/
def verschobenBis (beginn : Datum) : Nat :=
  let letzter := beginn.plusTage 7
  ((List.range 10).reverse.find? (fun i => inFrist argKalender letzter (letzter.plusTage i) = ja)).elim 8 (· + 8)

/-- Beide Module antworten gleich: Beginn Samstag, 30. Mai 2026, Meldung Montag, 8. Juni (Tag 10): hier `offen`, dort
    ‚ungeklärt‘. -/
theorem asvg_meldung_freier_endtag_wie_krankengeld :
    verschobenBis ⟨2026, 5, 30⟩ = 10 ∧ verschobenBis ⟨2026, 6, 1⟩ = 8 ∧
    meldungRechtzeitig ⟨2026, 5, 30⟩ (some ⟨2026, 6, 8⟩) none = offen ∧
    Krankengeld.tagesErgebnis { bemessungsgrundlage := 8000, meldetag := 10, verschobenBis := verschobenBis ⟨2026, 5, 30⟩ } 0 9
      = .meldungUngeklaert := by decide +kernel

/-! ## § 139: Höchstdauer und neuer Anspruch -/

/-- Umstände nach Abs 2a. -/
structure Abs2a where
  aufrechtesDienstverhaeltnis : Bool
  hoechstdauerAbgelaufen : Bool
  pensionsAntragAbgelehnt : Bool
  anspruchRehageld : Bool
  arbeitsunfaehig : Wertung
  antragBeimKrankenversicherer : Option Datum
  /-- Rechtskräftiges Ende des Gerichtsverfahrens, wenn es schon eingetreten ist. -/
  verfahrenBeendet : Option Datum

/-- § 139 Abs 2a Satz 1: Krankengeld in der zuletzt bezogenen Höhe nach Ablauf der Höchstdauer, ab dem Antrag, längstens bis zur
    rechtskräftigen Beendigung des Gerichtsverfahrens und nur solange die Arbeitsunfähigkeit dauert.
    @key 10008147/p139/abs2a/satz1 -/
def bisPensionsentscheidung (a : Abs2a) (tag : Datum) : Wertung :=
  match a.antragBeimKrankenversicherer with
  | none => nein
  | some antrag =>
    if !a.aufrechtesDienstverhaeltnis || !a.hoechstdauerAbgelaufen || !a.pensionsAntragAbgelehnt || a.anspruchRehageld then nein
    else if tag.lt antrag then nein
    else if (a.verfahrenBeendet.map (fun e => e.lt tag)).getD false then nein
    else a.arbeitsunfaehig

private def abs2aBeispiel : Abs2a :=
  ⟨true, true, true, false, ja, some ⟨2026, 3, 2⟩, some ⟨2026, 9, 30⟩⟩

theorem asvg_abs2a_grenzen :
    bisPensionsentscheidung abs2aBeispiel ⟨2026, 3, 1⟩ = nein ∧ bisPensionsentscheidung abs2aBeispiel ⟨2026, 3, 2⟩ = ja ∧
    bisPensionsentscheidung abs2aBeispiel ⟨2026, 9, 30⟩ = ja ∧ bisPensionsentscheidung abs2aBeispiel ⟨2026, 10, 1⟩ = nein ∧
    bisPensionsentscheidung { abs2aBeispiel with anspruchRehageld := true } ⟨2026, 4, 1⟩ = nein ∧
    bisPensionsentscheidung { abs2aBeispiel with arbeitsunfaehig := offen } ⟨2026, 4, 1⟩ = offen := by decide

/-- § 139 Abs 2b: Durch die Satzung kann bei abgelaufener Höchstdauer und ohne neuen Anspruch für notwendige, unaufschiebbare
    stationäre Aufenthalte Krankengeld gewährt werden. Nie `ja`: Die Satzung muss es vorsehen, und sie ‚kann‘.
    @key 10008147/p139/abs2b -/
def bisStationaer (satzungSiehtVor abgelaufen neuerAnspruch : Bool) (notwendigUnaufschiebbar : Wertung) : Wertung :=
  if !satzungSiehtVor || !abgelaufen || neuerAnspruch || notwendigUnaufschiebbar = nein then nein else offen

theorem asvg_abs2b_nie_ja (s a n : Bool) (w : Wertung) : bisStationaer s a n w ≠ ja := by
  cases s <;> cases a <;> cases n <;> cases w <;> decide

theorem asvg_abs2b_beispiele :
    bisStationaer true true false ja = offen ∧ bisStationaer false true false ja = nein ∧ bisStationaer true true true ja = nein ∧
    bisStationaer true false false ja = nein := by decide

/-- § 139 Abs 3 Satz 1: Fällt der Anspruch vor Ablauf der Höchstdauer weg und entsteht er wegen derselben Krankheit innerhalb von
    13 Wochen neu, zählen die verbrauchten Tage mit. Ergebnis: die auf die Höchstdauer anzurechnenden Tage des früheren Falls.
    War die Höchstdauer bei derselben Krankheit abgelaufen, gilt die Sperre des Abs 4 (`sperreEntfaellt`), nicht dieser Absatz: `none`.
    @key 10008147/p139/abs3/satz1 -/
def angerechneteTage (frueherVerbraucht : Nat) (wegfall neuerAnspruch : Datum) (dieselbeKrankheit hoechstdauerAbgelaufen : Bool) :
    Option Nat :=
  if dieselbeKrankheit && hoechstdauerAbgelaufen then none
  else some (if dieselbeKrankheit && !(wegfall.plusTage 91).lt neuerAnspruch then frueherVerbraucht else 0)

theorem asvg_abs3_dreizehn_wochen :
    angerechneteTage 100 ⟨2026, 1, 1⟩ ⟨2026, 4, 2⟩ true false = some 100 ∧
    angerechneteTage 100 ⟨2026, 1, 1⟩ ⟨2026, 4, 3⟩ true false = some 0 ∧
    angerechneteTage 100 ⟨2026, 1, 1⟩ ⟨2026, 2, 1⟩ false false = some 0 ∧
    angerechneteTage 100 ⟨2026, 1, 1⟩ ⟨2026, 2, 1⟩ true true = none := by
  decide

/-- § 139 Abs 3 Satz 2: Beziehern einer Leistung nach AlVG, ÜHG oder AMSG gebührt das Krankengeld auch im Fortsetzungsfall erst ab dem
    vierten Tag. Für andere sagt der Text nur ‚Fortsetzung‘; ob neue Wartetage laufen, regelt Abs 3 nicht (`none`).
    @key 10008147/p139/abs3/satz2 -/
def ersterTagBeiFortsetzung (beziehtAlvgOderAehnlich : Bool) : Option Nat :=
  if beziehtAlvgOderAehnlich then some (Krankengeld.wartetage + 1) else none

theorem asvg_abs3_vierter_tag : ersterTagBeiFortsetzung true = some 4 ∧ ersterTagBeiFortsetzung false = none := by decide

/-- § 139 Abs 4: Ist die Höchstdauer abgelaufen, kann ein neuer Anspruch wegen derselben Krankheit erst wieder entstehen nach
    mindestens 13 Wochen mit Krankengeldanspruch, 52 Wochen sonstiger Versicherung oder der Zusammenrechnung mit Vierteln (in Tagen:
    `4 · mitAnspruch + sonst ≥ 364`). Das ist eine Sperre: Ist sie weg, ist der Anspruch damit noch nicht belegt.
    @key 10008147/p139/abs4/satz1
    @key 10008147/p139/abs4/satz2 -/
def sperreEntfaellt (mitAnspruchTage sonstigeTage : Nat) : Bool := decide (364 ≤ 4 * mitAnspruchTage + sonstigeTage)

theorem asvg_sperre_abs4_mischung :
    sperreEntfaellt 91 0 = true ∧ sperreEntfaellt 90 0 = false ∧ sperreEntfaellt 0 364 = true ∧ sperreEntfaellt 0 363 = false ∧
    sperreEntfaellt 60 124 = true ∧ sperreEntfaellt 60 123 = false := by decide

/-- § 139 Abs 6 Satz 1: Die Information ist sechs Wochen (42 Tage) vor Ablauf der Höchstdauer fällig: am zurückgerechneten Tag, ohne
    Verschiebung.
    @key 10008147/p139/abs6/satz1 -/
def informationFaellig (letzterTagHoechstdauer : Datum) : Datum := Datum.ofTag (letzterTagHoechstdauer.toTag - 42)

theorem asvg_information_sechs_wochen : informationFaellig ⟨2026, 12, 31⟩ = ⟨2026, 11, 19⟩ := by decide +kernel

/-! ## § 140: Anrechnung ruhender Zeiten -/

/-- Ruhensgründe, die für die Anrechnung zu unterscheiden sind. -/
inductive Ruhensgrund where
  | p89
  | meldung
  | fortzahlungGanz
  | fortzahlungHalb
  | uebergangsgeld
  | zivildienst
  | ausbildungsdienst
  | pflegekarenzgeld
  | wiedereingliederungsgeld
  | verfuegungAbs6
  deriving DecidableEq, Repr

/-- § 140: Angerechnet werden die Zeiten des Ruhens nach § 89, § 143 Abs 1 Z 1, Z 3 zweiter Halbsatz (Weiterleistung von 50 vH), Z 4
    und Abs 6, sonst keine.
    @key 10008147/p140/t1 -/
def anzurechnen : Ruhensgrund → Bool
  | .p89 | .meldung | .fortzahlungHalb | .uebergangsgeld | .verfuegungAbs6 => true
  | .fortzahlungGanz | .zivildienst | .ausbildungsdienst | .pflegekarenzgeld | .wiedereingliederungsgeld => false

theorem asvg_volle_fortzahlung_nicht_angerechnet :
    anzurechnen .fortzahlungGanz = false ∧ anzurechnen .fortzahlungHalb = true ∧ anzurechnen .wiedereingliederungsgeld = false ∧
    anzurechnen .verfuegungAbs6 = true := by decide

/-! ## § 141 Abs 3 und 5 -/

/-- Grenze des Angehörigeneinkommens nach Abs 3 in Cent (Anmerkung 1 im RIS; 2027: BGBl II Nr 386/2026), mit Jahr. -/
def angehoerigenGrenze : Nat → Option Nat
  | 2017 => some 51021 | 2018 => some 52501 | 2019 => some 53551 | 2020 => some 55211 | 2021 => some 57033 | 2022 => some 58231
  | 2023 => some 60036 | 2024 => some 62137 | 2025 => some 66052 | 2026 => some 70874 | 2027 => some 74134 | _ => none

/-- § 141 Abs 3: Erhöhung nur, wenn die Satzung sie vorsieht und ein Angehöriger (§ 123 Abs 2, 4, 7, 8) im Inland lebt, dessen Einkommen
    ‚aus selbständiger oder unselbständiger Erwerbstätigkeit, aus einem Lehr- oder Ausbildungsverhältnis oder auf Grund des Bezuges von
    Geldleistungen aus der Sozialversicherung‘ (ohne Leistungen wegen des körperlichen Zustands) die Grenze nicht übersteigt.
    `erwerbsUndSvEinkommenCent` zählt nur diese Quellen, nicht etwa Mieteinnahmen. Die Satzung ‚kann‘: höchstens `offen`.
    @key 10008147/p141/abs3/satz1
    @key 10008147/p141/abs3/satz2 -/
def familienerhoehung (satzungSiehtVor angehoerigerImInland : Bool) (erwerbsUndSvEinkommenCent jahr : Nat) : Wertung :=
  if !satzungSiehtVor || !angehoerigerImInland then nein
  else match angehoerigenGrenze jahr with
    | some g => if g < erwerbsUndSvEinkommenCent then nein else offen
    | none => offen

theorem asvg_familienerhoehung_grenze :
    familienerhoehung true true 70874 2026 = offen ∧ familienerhoehung true true 70875 2026 = nein ∧
    familienerhoehung false true 0 2026 = nein ∧ familienerhoehung true false 0 2026 = nein ∧
    familienerhoehung true true 1000000 2016 = offen ∧
    familienerhoehung true true 74134 2027 = offen ∧ familienerhoehung true true 74135 2027 = nein := by decide

/-- § 141 Abs 5: Monatsbetrag für Selbstversicherte nach § 19a Abs 6 in Cent (Anmerkung 2 im RIS; 2027: BGBl II Nr 386/2026), mit Jahr. -/
def selbstversichertMonat : Nat → Option Nat
  | 2017 => some 15289 | 2018 => some 15732 | 2019 => some 16047 | 2020 => some 16544 | 2021 => some 17090 | 2022 => some 17449
  | 2023 => some 17990 | 2024 => some 18620 | 2025 => some 19793 | 2026 => some 21238 | 2027 => some 22215 | _ => none

/-- § 141 Abs 5 Satz 2: je Kalendertag ein Dreißigstel; der Text sagt nichts zur Rundung, daher unterer und oberer Wert in Cent.
    @key 10008147/p141/abs5/satz1
    @key 10008147/p141/abs5/satz2
    @key 10008147/p141/abs5/satz3
    @key 10008147/p141/abs5/satz4 -/
def selbstversichertTag (jahr : Nat) : Option (Nat × Nat) :=
  (selbstversichertMonat jahr).map (fun m => (m / 30, (m + 29) / 30))

theorem asvg_selbstversichert_tagesbetrag :
    selbstversichertTag 2026 = some (707, 708) ∧ selbstversichertTag 2017 = some (509, 510) ∧
    selbstversichertTag 2027 = some (740, 741) ∧ selbstversichertTag 2028 = none := by
  decide

/-! ## § 142: Versagung -/

/-- § 142 Abs 1: Versagt ist das Krankengeld (nur dieses), wenn die Krankheit durch schuldhafte Beteiligung an einem Raufhandel
    zugezogen wurde und eine rechtskräftige Verurteilung nach § 91 StGB vorliegt (Z 1), oder sie unmittelbare Folge von Trunkenheit
    oder Suchtgiftmissbrauch ist (Z 2).
    @key 10008147/p142/abs1/satz1
    @key 10008147/p142/abs1/z1
    @key 10008147/p142/abs1/z2 -/
def versagt (schuldhafterRaufhandel : Wertung) (verurteiltNachP91 : Bool) (unmittelbareFolgeRausch : Wertung) : Wertung :=
  oder (if verurteiltNachP91 then schuldhafterRaufhandel else nein) unmittelbareFolgeRausch

theorem asvg_raufhandel_nur_mit_verurteilung :
    versagt ja false nein = nein ∧ versagt ja true nein = ja ∧ versagt nein true nein = nein ∧ versagt nein false ja = ja ∧
    versagt nein false offen = offen := by decide

/-- § 142 Abs 2: Halbes Krankengeld an die im Inland wohnenden bedürftigen Angehörigen (in der Reihenfolge des § 123), wenn ihr
    Unterhalt mangels anderweitiger Versorgung vorwiegend vom Versicherten bestritten wurde und sie an der Ursache nicht schuldhaft
    beteiligt waren. `tagessatzHaette`: was dem Versicherten gebührt hätte. `none`: nicht entschieden.
    @key 10008147/p142/abs2 -/
def angehoerigenHaelfte (wohntImInland : Bool) (beduerftig vorwiegendUnterhalten schuldhaftBeteiligt : Wertung)
    (tagessatzHaette : Nat) : Option Nat :=
  match alle [ofBool wohntImInland, beduerftig, vorwiegendUnterhalten, nicht schuldhaftBeteiligt] with
  | ja => some (tagessatzHaette / 2)
  | nein => some 0
  | offen => none

theorem asvg_angehoerige_haelfte :
    angehoerigenHaelfte true ja ja nein 5000 = some 2500 ∧ angehoerigenHaelfte false ja ja nein 5000 = some 0 ∧
    angehoerigenHaelfte true ja ja ja 5000 = some 0 ∧ angehoerigenHaelfte true offen ja nein 5000 = none := by decide

/-! ## § 143: Ruhen (Ergänzung) -/

/-- § 143 Abs 1 Satz 1 und Z 5 bis 8: Auszahlung am Tag nach Ruhen wegen Zivildienst, Ausbildungsdienst ab dem 13. Monat,
    Pflegekarenzgeld (in dessen Höhe) und Wiedereingliederungsgeld. `ausbildungsdienstMonat`: 0 ohne Ausbildungsdienst.
    @key 10008147/p143/abs1/satz1
    @key 10008147/p143/abs1/z5
    @key 10008147/p143/abs1/z6
    @key 10008147/p143/abs1/z7
    @key 10008147/p143/abs1/z8 -/
def auszahlung (tagessatz : Nat) (zivildienst : Bool) (ausbildungsdienstMonat pflegekarenzgeldTag : Nat)
    (wiedereingliederungsgeld : Bool) : Nat :=
  if zivildienst || decide (13 ≤ ausbildungsdienstMonat) || wiedereingliederungsgeld then 0
  else tagessatz - pflegekarenzgeldTag

theorem asvg_ruhen_z5_bis_z8 :
    auszahlung 6000 true 0 0 false = 0 ∧ auszahlung 6000 false 12 0 false = 6000 ∧ auszahlung 6000 false 13 0 false = 0 ∧
    auszahlung 6000 false 0 2000 false = 4000 ∧ auszahlung 6000 false 0 7000 false = 0 ∧ auszahlung 6000 false 0 0 true = 0 := by
  decide

/-- § 143 Abs 2 Satz 2: Das Krankengeld ist auch für die zurückliegende Zeit zu gewähren, wenn persönliche Verhältnisse oder besondere
    Gründe es gerechtfertigt erscheinen lassen. Ohne Ruhen (rechtzeitige Meldung, `Krankengeld.ruhtWegenMeldungAm`) stellt sich die
    Frage nicht (`ja`). Ist wegen eines freien achten Tages ungewiss, ob es überhaupt ruht (`verschobenBis`), ist die Antwort
    ohne Rechtfertigung `offen`.
    @key 10008147/p143/abs2/satz2 -/
def zurueckliegendGewaehrt (meldetag tag : Nat) (gerechtfertigt : Wertung) (verschobenBis : Nat := 8) : Wertung :=
  if Krankengeld.ruhtWegenMeldungAm meldetag tag then
    if meldetag ≤ verschobenBis then oder offen gerechtfertigt else gerechtfertigt
  else ja

theorem asvg_nachtraeglich_nur_gerechtfertigt :
    zurueckliegendGewaehrt 20 10 nein = nein ∧ zurueckliegendGewaehrt 20 10 ja = ja ∧ zurueckliegendGewaehrt 20 25 nein = ja ∧
    zurueckliegendGewaehrt 8 3 nein = ja ∧ zurueckliegendGewaehrt 10 9 nein 10 = offen ∧ zurueckliegendGewaehrt 10 9 ja 10 = ja ∧
    zurueckliegendGewaehrt 11 9 nein 10 = nein ∧ zurueckliegendGewaehrt 9 5 nein = nein := by decide

/-- § 143 Abs 4: Bei mehrfachem Anspruch ruht nach Z 3 nur die Versicherung aus dem Beschäftigungsverhältnis, aus dem mindestens
    50 vH fortbezogen werden.
    @key 10008147/p143/abs4 -/
def z3Anwendbar (mehrfach : Bool) (fortbezugDiesesVerhaeltnisses : Nat) : Bool :=
  !mehrfach || decide (50 ≤ fortbezugDiesesVerhaeltnisses)

theorem asvg_z3_nur_ab_haelfte : z3Anwendbar true 49 = false ∧ z3Anwendbar true 50 = true ∧ z3Anwendbar false 0 = true := by decide

/-- § 143 Abs 5 lit a und b: Teilentgelt für Lehrlinge nach § 17a BAG und Entgelt aus dem Dienstverhältnis eines Hausbesorgers lassen
    das Krankengeld nach Z 3 nicht ruhen; im Übrigen ruht es nach der Höhe der Weiterleistung. Schlussteil: Erhöhungen der Bezüge nach
    Beginn der Arbeitsunfähigkeit (Gesetz oder Kollektivvertrag) bleiben außer Betracht: `fortzahlungProzentAnfang` ist der Prozentsatz
    ohne sie.
    @key 10008147/p143/abs5/satz1
    @key 10008147/p143/abs5/lita
    @key 10008147/p143/abs5/litb
    @key 10008147/p143/abs5/s1 -/
def ruhenNachAbs5 (teilentgeltLehrling hausbesorgerEntgelt : Bool) (fortzahlungProzentAnfang : Nat) : Krankengeld.Ruhen :=
  if teilentgeltLehrling || hausbesorgerEntgelt then .nein else Krankengeld.ruhen fortzahlungProzentAnfang

theorem asvg_lehrling_und_hausbesorger_ruhen_nicht :
    ruhenNachAbs5 true false 100 = .nein ∧ ruhenNachAbs5 false true 100 = .nein ∧ ruhenNachAbs5 false false 100 = .ganz ∧
    ruhenNachAbs5 false false 50 = .zurHaelfte := by decide

/-- Gründe nach Abs 6 Z 1 bis 3. -/
structure Abs6 where
  /-- Z 1: Ladung zum Kontrollarzt ohne wichtigen Grund nicht befolgt. -/
  kontrollarztVersaeumt : Bool
  /-- Z 2: Anstaltspflege trotz Voraussetzungen des § 144 Abs 2 abgelehnt. -/
  anstaltspflegeAbgelehnt : Bool
  /-- Z 3: wiederholt Krankenordnung oder ärztliche Anordnungen verletzt. -/
  wiederholtVerletzt : Bool

/-- § 143 Abs 6: Der Träger kann das Ruhen verfügen, aber nur, wenn einer der drei Gründe vorliegt und vorher schriftlich auf die
    Folgen hingewiesen wurde. Höchstens `offen` (Ermessen).
    @key 10008147/p143/abs6/satz1
    @key 10008147/p143/abs6/z1
    @key 10008147/p143/abs6/z2
    @key 10008147/p143/abs6/z3
    @key 10008147/p143/abs6/s1 -/
def ruhenVerfuegbar (g : Abs6) (schriftlichHingewiesen : Bool) : Wertung :=
  if schriftlichHingewiesen && (g.kontrollarztVersaeumt || g.anstaltspflegeAbgelehnt || g.wiederholtVerletzt) then offen else nein

theorem asvg_ruhen_nur_mit_hinweis (g : Abs6) : ruhenVerfuegbar g false = nein := rfl

theorem asvg_ruhen_verfuegung_beispiele :
    ruhenVerfuegbar ⟨true, false, false⟩ true = offen ∧ ruhenVerfuegbar ⟨false, true, false⟩ true = offen ∧
    ruhenVerfuegbar ⟨false, false, true⟩ true = offen ∧ ruhenVerfuegbar ⟨false, false, false⟩ true = nein := by decide

/-- Die Grenzbeträge und Monatsbeträge je Jahr (Cent), wie in den Anmerkungen des RIS; 2027 nach BGBl II Nr 386/2026; außerhalb 2017 bis 2027 nicht belegt. -/
theorem asvg_jahresreihen_141 :
    ([2016, 2017, 2018, 2019, 2020, 2021, 2022, 2023, 2024, 2025, 2026, 2027, 2028].map angehoerigenGrenze) =
      [none, some 51021, some 52501, some 53551, some 55211, some 57033, some 58231, some 60036, some 62137, some 66052,
        some 70874, some 74134, none] ∧
    ([2016, 2017, 2018, 2019, 2020, 2021, 2022, 2023, 2024, 2025, 2026, 2027, 2028].map selbstversichertMonat) =
      [none, some 15289, some 15732, some 16047, some 16544, some 17090, some 17449, some 17990, some 18620, some 19793,
        some 21238, some 22215, none] := by
  decide

/-- Abs 2a und 2b: jede Voraussetzung ist nötig. -/
theorem asvg_abs2a_jede_noetig :
    let a : Abs2a := ⟨true, true, true, false, ja, some ⟨2026, 1, 10⟩, none⟩
    bisPensionsentscheidung a ⟨2026, 2, 1⟩ = ja ∧
    bisPensionsentscheidung { a with aufrechtesDienstverhaeltnis := false } ⟨2026, 2, 1⟩ = nein ∧
    bisPensionsentscheidung { a with hoechstdauerAbgelaufen := false } ⟨2026, 2, 1⟩ = nein ∧
    bisPensionsentscheidung { a with pensionsAntragAbgelehnt := false } ⟨2026, 2, 1⟩ = nein ∧
    bisPensionsentscheidung { a with anspruchRehageld := true } ⟨2026, 2, 1⟩ = nein ∧
    bisPensionsentscheidung { a with antragBeimKrankenversicherer := none } ⟨2026, 2, 1⟩ = nein ∧
    bisPensionsentscheidung { a with verfahrenBeendet := some ⟨2026, 1, 31⟩ } ⟨2026, 2, 1⟩ = nein ∧
    bisStationaer true true false offen = offen ∧ bisStationaer true true false nein = nein := by
  decide +kernel

end AustrianLawLean.ASVG.KrankengeldLuecken138
