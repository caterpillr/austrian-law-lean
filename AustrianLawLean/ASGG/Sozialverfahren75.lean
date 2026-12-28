import AustrianLawLean.ASGG.Sozialklage67
import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# Sozialrechtssachen: Vorfrage, Verfahren, Tod des Klägers, Klage und Beweise (§§ 74 bis 76, 81 bis 83, 85 bis 88 ASGG)

Die Klage muss keinen Betrag nennen, das Gericht erhebt die Beweise von Amts wegen, und beim Tod der klagenden Person dürfen
Angehörige weitermachen.

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, ASGG (Gesetzesnummer `10000813`): § 74 (`NOR12015051`), § 75
(`NOR40124906`), § 76 (`NOR40257216`), § 81 (`NOR40110115`), § 82 (`NOR12011342`), § 83 (`NOR40243580`), § 85 (`NOR40030108`),
§ 87 (`NOR12014381`), § 88 (`NOR12011348`), § 86 (`NOR12011346`).

Stichtage: § 75 in der gelesenen Fassung seit 1. Juli 2011 (§ 98 Abs 25), nach dem Tag des Verfahrensschritts; § 83 seit 1. Mai 2022
(§ 98 Abs 31), nach dem Tag der Klage. Davor ist die Antwort offen.

Übergang: § 76 Abs 4 mit der Ausnahme für den Angehörigenbonus seit 23. Dezember 2023 (§ 98 Abs 33, RIS `NOR40279873`).

Zitate:
* **§ 74 Abs 2 ASGG** (`NOR12015051`): „soweit der Kläger seinen Anspruch dem Grunde und der Höhe nach glaubhaft macht.“
* **§ 75 Abs 1 ASGG** (`NOR40124906`): „sowie über Versäumungsurteile sind, ausgenommen in Rechtsstreitigkeiten nach § 65 Abs. 1 Z 3 und 7, nicht anzuwenden.“
* **§ 76 Abs 2 ASGG** (`NOR40257216`): „alle diese Personen jedoch nur, wenn sie mit dem Kläger zur Zeit seines Todes in häuslicher Gemeinschaft gelebt haben“.
* **§ 82 Abs 3 ASGG** (`NOR12011342`): „einen bestimmten Geldbetrag, wenn es auf eine Leistung gerichtet ist“.
* **§ 82 Abs 4 ASGG** (`NOR12011342`): „so zu verstehen, daß es auf das für den Versicherten Günstigste gerichtet ist.“
* **§ 87 Abs 1 ASGG** (`NOR12014381`): „das Gericht sämtliche notwendig erscheinenden Beweise von Amts wegen aufzunehmen“.
* **§ 87 Abs 4 ASGG** (`NOR12014381`): „wenn der Beklagte das Vorliegen der Voraussetzungen dieser Pflicht beweist.“
* **§ 98 Abs 33 ASGG** (`NOR40279873`): „§ 65 Abs. 1 Z 1 und 2 sowie § 76 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 161/2023 treten mit dem der Kundmachung folgenden Tag in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 (`ris.py judikatur "ASGG §76" --gericht Justiz`, 14 Treffer; weitere Treffer zu §§ 74, 75, 82 bis 88).

* **RS0128857** (`ECLI:AT:OGH0002:2013:RS0128857`; 2013-05-28): »Eine häusliche Gemeinschaft mit dem Versicherten liegt dann vor, wenn eine wirtschaftliche und finanzielle Interessengemeinschaft mit dem Ziel besteht, die Kosten der Lebenshaltung durch Zusammenwirtschaften zu vermindern, wobei ein gewisses Maß an Zusammenwohnen notwendig ist.«
* **RS0107193** (`ECLI:AT:OGH0002:1997:RS0107193`; 2009-07-30): »Bei Klagen auf Gewährung von Insolvenz-Ausfallgeld muß ein bestimmter Betrag gefordert und auch der Rechtsgrund angegeben werden; ein Begehren auf Zuspruch im gesetzlichen Ausmaß genügt nicht, weil § 82 ASGG hinsichtlich solcher Ansprüche nicht anzuwenden ist«
* **RW0000183** (`ECLI:AT:OLG0009:1997:RW0000183`; OLG Wien; 1997-04-25): »Wenn ein Versicherter der Klage eine Ausfertigung des Bescheides nicht anschließt, ist ihm ein entsprechender (befristeter) Verbesserungsauftrag zu erteilen. Wird diese Aufforderung nicht befolgt, darf die Klage nicht zurückgewiesen werden.«

## Befunde

* **Befund:** Bei Pension und Pflegegeld braucht die Klage keinen Geldbetrag, beim Insolvenz-Entgelt schon (`asgg_betrag`).
* **Befund:** Stirbt die klagende Person und lebt ein eingetragener Partner im Haushalt, ist offen, wer weitermachen darf (`asgg_nachfolge`).

## Annahmen

* Eingetragene Partner nennt § 76 Abs 2 nicht, und die Liste des § 43 EPG (NOR40233249) nennt das ASGG nicht. Ob sie wie Ehegatten
  aufnehmen dürfen, lässt das Modul offen.

## Nicht modelliert

* § 76 Abs 4 (Pflegegeld): wer aufnehmen darf, richtet sich nach § 19 Abs 3 BPGG (OGH RS0107431, siehe
  `BPGG/AnspruchsuebergangNachlass.lean`); hier nur, dass diese Maßgabe gilt.
* § 88: Beweise vor der Verhandlung: Verfahrensführung.
* @nicht-modelliert 10000813/p81/t1: Übermittlung an das Ministerium.
* @nicht-modelliert 10000813/p88/t1: Vorbereitende Beweisaufnahmen: Verfahrensführung.
* @nicht-modelliert 10000813/p74/abs1/satz2: Anregung des Verwaltungsverfahrens durch das Gericht.
* @nicht-modelliert 10000813/p74/abs1/satz3: Keine aufschiebende Wirkung des Rekurses.
* @nicht-modelliert 10000813/p74/abs1/satz4: Übermittlung der Entscheidung durch den Versicherungsträger.
* @nicht-modelliert 10000813/p74/abs2/satz2: Keine aufschiebende Wirkung des Rekurses.
* @nicht-modelliert 10000813/p74/abs2/satz3: Sinngemäße Anwendung des Rechts der einstweiligen Verfügungen.
* @nicht-modelliert 10000813/p74/abs2/satz4: Rückzahlung nach § 91 Abs 2 bis 5.
* @nicht-modelliert 10000813/p75/abs4/satz1: Bestellung eines Dolmetschers: Auswahl durch das Gericht.
* @nicht-modelliert 10000813/p75/abs4/satz2: Ersatzweise Bestellung.
* @nicht-modelliert 10000813/p75/abs4/satz3: Vorrang der Liste.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 74 bis 76, 81 bis 83, 85 bis 88 ASGG, OGH RS0128857, RS0107193 | `asgg_betrag`, `asgg_nachfolge`, `asgg_beweislast`

namespace AustrianLawLean.ASGG.Sozialverfahren75

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ASGG.Sozialklage67 (Gegenstand ziffer klageErlaubt)
open AustrianLawLean.Grundlagen.Fassungsstichtag (seit abStichtag)

/-- Trifft den Gegenstand eine der genannten Ziffern des § 65 Abs 1? -/
def inZiffern (g : Gegenstand) (zs : List Nat) : Bool :=
  match ziffer g with
  | some z => zs.contains z
  | none => false

/-! ## § 74: Vorfrage -/

/-- § 74 Abs 1: Ist das Verfahren zu unterbrechen? In Z 1, 4 und 6 bis 8, wenn Versicherungspflicht, Versicherungsberechtigung, Beginn
    oder Ende der Versicherung, Beitragsgrundlage oder Angehörigeneigenschaft als Vorfrage strittig ist.
    * @key 10000813/p74/abs1/satz1 -/
def unterbrechungWegenVorfrage (g : Gegenstand) (vorfrageStrittig : Bool) : Ausgang :=
  if inZiffern g [1, 4, 6, 7, 8] && vorfrageStrittig then .besteht else .nichtGeregelt

/-- § 74 Abs 2: Vorläufige Leistung während der Unterbrechung auf Antrag, soweit Grund und Höhe glaubhaft sind.
    * @key 10000813/p74/abs2/satz1 -/
def vorlaeufigeLeistung (antrag grundUndHoeheGlaubhaft : Bool) : Ausgang :=
  if antrag && grundUndHoeheGlaubhaft then .besteht else .nichtGeregelt

/-! ## § 75: Verfahrensbesonderheiten -/

/-- § 75 Abs 1: Gelten Ruhen wegen Nichterscheinens und Versäumungsurteil? Nur in Z 3 und 7. `none`: vor dem 1. Juli 2011.
    * @key 10000813/p75/abs1 -/
def versaeumungsfolgenAnwendbar (tag : Datum) (g : Gegenstand) : Option Bool := abStichtag ⟨2011, 7, 1⟩ tag (inZiffern g [3, 7])

/-- § 75 Abs 1a: Darf in einer Sozialrechtssache ein Kostenvorschuss für die Beweisaufnahme angeordnet werden? Nein; außerhalb der
    Gegenstände des § 65 regelt § 75 nichts.
    * @key 10000813/p75/abs1a -/
def kostenvorschussAnzuordnen (g : Gegenstand) : Ausgang :=
  if (ziffer g).isSome then .ausgeschlossen else .nichtGeregelt

/-- § 75 Abs 2: Ist der Sachverständige zur Erörterung eines schriftlichen Gutachtens zu laden? Ja, außer es bedarf offenkundig nicht.
    * @key 10000813/p75/abs2 -/
def sachverstaendigenZurVerhandlungLaden (offenkundigEntbehrlich : Wertung) : Wertung := offenkundigEntbehrlich.nicht

/-- § 75 Abs 3: Kann eine Sozialrechtssache ganz oder teilweise durch Vergleich enden? Ja; außerhalb der Gegenstände des § 65 regelt
    § 75 nichts.
    * @key 10000813/p75/abs3 -/
def vergleichZulaessig (g : Gegenstand) : Ausgang :=
  if (ziffer g).isSome then .besteht else .nichtGeregelt

/-! ## § 76: Tod des Klägers -/

/-- § 76 Abs 1: Unterbricht der Tod das Verfahren? In Z 1, 4, 6 und 8 und beim Kostenersatz des Versicherungsträgers (Z 5).
    * @key 10000813/p76/abs1 -/
def todUnterbricht (g : Gegenstand) : Ausgang :=
  if inZiffern g [1, 4, 6, 8] || g == .kostenersatzTraeger then .besteht else .nichtGeregelt

/-- Die Berechtigten in der Reihenfolge des § 76 Abs 2; die Schwiegerkinder nur beim BSVG (Abs 3). -/
inductive Nachfolger where
  | ehegatte
  | leiblicheKinder
  | wahlkinder
  | stiefkinder
  | schwiegerkinder
  | eltern
  | geschwister
  | verlassenschaftOderErben
  /-- Eingetragener Partner: nennt § 76 nicht. -/
  | eingetragenerPartner
  deriving DecidableEq, Repr

/-- § 76 Abs 2 und 3: die Reihenfolge. -/
def reihenfolge (bsvg : Bool) : List Nachfolger :=
  [.ehegatte, .leiblicheKinder, .wahlkinder, .stiefkinder] ++ (if bsvg then [.schwiegerkinder] else []) ++ [.eltern, .geschwister]

/-- § 76 Abs 2 und 3: Wer darf das unterbrochene Verfahren aufnehmen? Die erste Gruppe der Reihenfolge, die mit dem Kläger in häuslicher
    Gemeinschaft lebte (RS0128857); gibt es niemanden, die Verlassenschaft oder die Erben. `none` (offen), wenn ein eingetragener Partner
    im Haushalt lebte und kein Ehegatte: § 76 nennt ihn nicht.
    * @key 10000813/p76/abs2/satz1
    * @key 10000813/p76/abs2/satz2
    * @key 10000813/p76/abs3 -/
def berechtigt (bsvg : Bool) (imHaushalt : List Nachfolger) : Option Nachfolger :=
  if imHaushalt.contains .eingetragenerPartner && !imHaushalt.contains .ehegatte then none
  else some (((reihenfolge bsvg).find? (imHaushalt.contains ·)).getD .verlassenschaftOderErben)

/-- § 76 Abs 4: Richtet sich die Aufnahme nach § 19 Abs 3 BPGG? Bei Ansprüchen nach dem BPGG, ausgenommen beim Angehörigenbonus
    (Ausnahme seit 23. Dezember 2023, für Bescheide danach).
    * @key 10000813/p76/abs4 -/
def massgabeBPGG (bescheidTag : Datum) (pflegegeld angehoerigenbonus : Bool) : Wertung :=
  if angehoerigenbonus then (if Datum.le ⟨2023, 12, 23⟩ bescheidTag then .nein else .offen)
  else Wertung.ofBool pflegegeld

/-! ## §§ 82, 83: die Klage -/

/-- § 82 Abs 1 bis 3: Braucht die Klage des Versicherten einen bestimmten Geldbetrag? Nein in den Sozialrechtssachen um Leistungen, außer
    beim Insolvenz-Entgelt, für das § 82 nach OGH RS0107193 nicht gilt.
    * @key 10000813/p82/abs1
    * @key 10000813/p82/abs2/satz1
    * @key 10000813/p82/abs3/satz1
    * @key 10000813/p82/abs3/z1 -/
def geldbetragNoetig (g : Gegenstand) : Wertung :=
  match g with
  | .insolvenzEntgelt => .ja
  | .leistungsanspruch | .angehoerigenbonus | .kinderbetreuungsgeld => .nein
  | _ => .offen

/-- § 82 Abs 2: Reicht „im gesetzlichen Ausmaß“ bei Pensionsleistungen und Versicherungszeiten? Ja, wenn die angegebenen Tatsachen die
    nötigen Angaben enthalten.
    * @key 10000813/p82/abs2/z1
    * @key 10000813/p82/abs2/z2 -/
def imGesetzlichenAusmassGenuegt (pensionsleistungOderZeiten tatsachenVollstaendig : Bool) : Ausgang :=
  if pensionsleistungOderZeiten && tatsachenVollstaendig then .besteht else .nichtGeregelt

/-- § 82 Abs 3 Z 2: Muss die Klage einen bestimmten Grad der Gesundheitsstörung nennen, wenn sie sich auf Arbeitsunfall oder
    Berufskrankheit stützt? Nein; für andere Klagen sagt Z 2 nichts.
    * @key 10000813/p82/abs3/z2 -/
def gradNoetig (stuetztSichAufUnfallOderKrankheit : Bool) : Ausgang :=
  if stuetztSichAufUnfallOderKrankheit then .ausgeschlossen else .nichtGeregelt

/-- § 82 Abs 3 Z 3: Muss die Klage auf Feststellung von Versicherungszeiten die Zahl der Monate nennen? Nein; für andere Klagen sagt
    Z 3 nichts.
    * @key 10000813/p82/abs3/z3 -/
def monateNoetig (gerichtetAufVersicherungszeiten : Bool) : Ausgang :=
  if gerichtetAufVersicherungszeiten then .ausgeschlossen else .nichtGeregelt

/-- § 82 Abs 4: „im gesetzlichen Ausmaß“ heißt das für den Versicherten Günstigste; bei zwei möglichen Beträgen zählt der höhere.
    * @key 10000813/p82/abs4 -/
def gesetzlichesAusmass (a b : Nat) : Nat := max a b

/-- § 82 Abs 5: Schließt das Leistungsbegehren aus einem Arbeitsunfall oder einer Berufskrankheit das Eventualbegehren auf Feststellung
    ein? Ja, soweit darüber noch nicht abgesprochen ist.
    * @key 10000813/p82/abs5 -/
def eventualbegehrenFeststellung (leistungsbegehrenAusUnfall schonAbgesprochen : Bool) : Bool :=
  leistungsbegehrenAusUnfall && !schonAbgesprochen

/-- § 83: Ist der Bescheid anzuschließen? Ja, außer beim Sozialhilfeersatz (Z 3). Fehlt er, gibt es nach RW0000183 nur einen
    Verbesserungsauftrag, keine Zurückweisung. Vor dem 1. Mai 2022 offen.
    * @key 10000813/p83/t1 -/
def bescheidAnzuschliessen (klagetag : Datum) (g : Gegenstand) : Wertung :=
  seit ⟨2022, 5, 1⟩ klagetag <|
    match ziffer g with
    | none => .offen
    | some 3 => .nein
    | some _ => .ja

/-! ## §§ 85, 86: Beantwortung und Änderung -/

/-- § 85 Abs 1: die Frist in Wochen, die der Vorsitzende dem Versicherungsträger zur Klagebeantwortung setzt (Z 1, 2 und 4 bis 8).
    * @key 10000813/p85/abs1 -/
def beantwortungsFristWochen (g : Gegenstand) : Option Nat :=
  if inZiffern g [1, 2, 4, 5, 6, 7, 8] then some 2 else none

/-- § 85 Abs 2: Wird die Klage beim Versicherungsträger eingebracht, leitet er sie binnen zwei Wochen weiter und beantwortet sie ohne
    Auftrag.
    * @key 10000813/p85/abs2/satz1
    * @key 10000813/p85/abs2/z1
    * @key 10000813/p85/abs2/z2 -/
def weiterleitungRechtzeitig (erhaltenTag weitergeleitetTag : Nat) : Bool := decide (weitergeleitetTag ≤ erhaltenTag + 14)

/-- § 86: Darf die Klage ohne Zustimmung des Beklagten geändert werden? Beim Gesundheitszustand, beim Ausmaß der Leistung und bei der
    Zahl der Versicherungszeiten bis zum Schluss der Verhandlung (Z 1, 2, 4, 6 bis 8 und Kostenersatz des Trägers).
    * @key 10000813/p86/t1/satz1 -/
def aenderungOhneZustimmung (g : Gegenstand) (betrifftGesundheitAusmassOderZeiten vorSchluss : Bool) : Ausgang :=
  if (inZiffern g [1, 2, 4, 6, 7, 8] || g == .kostenersatzTraeger) && betrifftGesundheitAusmassOderZeiten && vorSchluss then .besteht
  else .nichtGeregelt

/-- § 86 Satz 2: Die §§ 67 und 69 gelten für die Änderung nach Satz 1 nicht: Ist sie zulässig, braucht es dafür weder Bescheid noch
    Säumnis; sonst bleibt es bei `klageErlaubt`.
    * @key 10000813/p86/t1/satz2 -/
def klageErlaubtNachAenderung (g : Gegenstand) (betrifftGesundheitAusmassOderZeiten vorSchluss bescheidErlassen : Bool)
    (saeumnis : Wertung) : Wertung :=
  if aenderungOhneZustimmung g betrifftGesundheitAusmassOderZeiten vorSchluss = .besteht then .ja
  else klageErlaubt g bescheidErlassen saeumnis

/-! ## § 87: Beweise -/

/-- § 87 Abs 1 und 2: Nimmt das Gericht die notwendigen Beweise von Amts wegen auf? Ja, außer beim Sozialhilfeersatz (Z 3).
    * @key 10000813/p87/abs1
    * @key 10000813/p87/abs2 -/
def beweiseVonAmtsWegen (g : Gegenstand) : Bool := !inZiffern g [3]

/-- § 87 Abs 3: Gelten die Regeln über zugestandene Tatsachen gegen diese Partei? Gegen den Versicherungsträger und gegen den
    qualifiziert vertretenen Versicherten.
    * @key 10000813/p87/abs3 -/
def gestaendnisAnwendbar (parteiIstTraeger qualifiziertVertreten : Bool) : Bool := parteiIstTraeger || qualifiziertVertreten

/-- § 87 Abs 4: Trägt der Beklagte die Beweislast? Beim Rückersatz (Z 2), beim Kostenersatz des Versicherten (Z 5) und bei der Klage auf
    Geld statt Sachleistung nach § 20 BPGG.
    * @key 10000813/p87/abs4/satz1
    * @key 10000813/p87/abs4/satz2 -/
def beweislastBeimBeklagten (g : Gegenstand) (geldStattSachleistung20BPGG : Bool) : Bool :=
  g == .rueckersatz || g == .kostenersatzVersicherter || geldStattSachleistung20BPGG

/-- § 87 Abs 5: Darf die Person Sachverständige sein? Nicht, wenn sie beim Beklagten angestellt ist oder von ihm in Leistungssachen häufig
    bestellt wird.
    * @key 10000813/p87/abs5 -/
def sachverstaendigerAusgeschlossen (beimBeklagtenAngestellt haeufigBeschaeftigt : Bool) : Bool :=
  beimBeklagtenAngestellt || haeufigBeschaeftigt

/-! ## Sätze und Beispiele -/

/-- **Satz (Betrag):** Beim Pflegegeld kein Betrag nötig, beim Insolvenz-Entgelt schon. -/
theorem asgg_betrag :
    geldbetragNoetig .leistungsanspruch = .nein ∧ geldbetragNoetig .insolvenzEntgelt = .ja ∧
    bescheidAnzuschliessen ⟨2027, 1, 1⟩ .leistungsanspruch = .ja ∧ bescheidAnzuschliessen ⟨2027, 1, 1⟩ .sozialhilfeErsatz = .nein ∧
    bescheidAnzuschliessen ⟨2022, 4, 30⟩ .leistungsanspruch = .offen ∧ bescheidAnzuschliessen ⟨2022, 5, 1⟩ .leistungsanspruch = .ja := by
  decide +kernel

/-- **Satz (Aufnahme):** Ein Kind im Haushalt geht den Eltern vor; das Schwiegerkind zählt nur beim BSVG; ohne Haushalt die
    Verlassenschaft. Lebt nur ein eingetragener Partner dort (oder mit Kindern, ohne Ehegatten), ist es offen. -/
theorem asgg_nachfolge :
    berechtigt false [.eltern, .wahlkinder] = some .wahlkinder ∧
    berechtigt false [.schwiegerkinder, .eltern] = some .eltern ∧
    berechtigt true [.schwiegerkinder, .eltern] = some .schwiegerkinder ∧
    berechtigt false [] = some .verlassenschaftOderErben ∧
    berechtigt false [.eingetragenerPartner] = none ∧
    berechtigt false [.eingetragenerPartner, .leiblicheKinder] = none ∧
    berechtigt false [.eingetragenerPartner, .ehegatte] = some .ehegatte ∧
    todUnterbricht .leistungsanspruch = .besteht ∧ todUnterbricht .insolvenzEntgelt = .nichtGeregelt := by
  decide

/-- **Satz (Beweise):** Beim Rückersatz beweist der Träger; beim Sozialhilfeersatz ermittelt das Gericht nicht von Amts wegen;
    Versäumungsurteile gibt es nur in Z 3 und 7. -/
theorem asgg_beweislast :
    beweislastBeimBeklagten .rueckersatz false = true ∧ beweislastBeimBeklagten .leistungsanspruch false = false ∧
    beweiseVonAmtsWegen .sozialhilfeErsatz = false ∧ versaeumungsfolgenAnwendbar ⟨2027, 1, 1⟩ .leistungsanspruch = some false ∧
    versaeumungsfolgenAnwendbar ⟨2027, 1, 1⟩ .insolvenzEntgelt = some true ∧
    versaeumungsfolgenAnwendbar ⟨2011, 6, 30⟩ .insolvenzEntgelt = none ∧
    versaeumungsfolgenAnwendbar ⟨2011, 7, 1⟩ .insolvenzEntgelt = some true := by
  decide +kernel

/-- **Satz (Ziffern):** was je Gegenstand gilt: Unterbrechung wegen Vorfrage, Versäumungsfolgen, Unterbrechung durch Tod,
    Beantwortungsfrist, Änderung ohne Zustimmung, Bescheid. -/
theorem asgg_tabellen75 :
    Sozialklage67.musterAlleGegenstaende.map (unterbrechungWegenVorfrage · true) =
      [.besteht, .besteht, .nichtGeregelt, .nichtGeregelt, .besteht, .besteht, .nichtGeregelt, .nichtGeregelt, .besteht, .besteht,
        .besteht, .besteht, .besteht, .besteht, .nichtGeregelt, .nichtGeregelt] ∧
    unterbrechungWegenVorfrage .leistungsanspruch false = .nichtGeregelt ∧
    Sozialklage67.musterAlleGegenstaende.map (versaeumungsfolgenAnwendbar ⟨2027, 1, 1⟩) =
      [some false, some false, some false, some true, some false, some false, some false, some false, some false, some true, some false,
        some false, some false, some false, some false, some false] ∧
    Sozialklage67.musterAlleGegenstaende.map todUnterbricht =
      [.besteht, .besteht, .nichtGeregelt, .nichtGeregelt, .besteht, .besteht, .besteht, .nichtGeregelt, .besteht, .nichtGeregelt,
        .besteht, .besteht, .besteht, .besteht, .nichtGeregelt, .nichtGeregelt] ∧
    Sozialklage67.musterAlleGegenstaende.map beantwortungsFristWochen =
      [some 2, some 2, some 2, none, some 2, some 2, some 2, some 2, some 2, some 2, some 2, some 2, some 2, some 2, none, none] ∧
    Sozialklage67.musterAlleGegenstaende.map (aenderungOhneZustimmung · true true) =
      [.besteht, .besteht, .besteht, .nichtGeregelt, .besteht, .besteht, .besteht, .nichtGeregelt, .besteht, .besteht, .besteht,
        .besteht, .besteht, .besteht, .nichtGeregelt, .nichtGeregelt] ∧
    aenderungOhneZustimmung .leistungsanspruch false true = .nichtGeregelt ∧
    aenderungOhneZustimmung .leistungsanspruch true false = .nichtGeregelt ∧
    Sozialklage67.musterAlleGegenstaende.map (bescheidAnzuschliessen ⟨2027, 1, 1⟩) =
      [.ja, .ja, .ja, .nein, .ja, .ja, .ja, .ja, .ja, .ja, .ja, .ja, .ja, .ja, .offen, .offen] ∧
    Sozialklage67.musterAlleGegenstaende.map kostenvorschussAnzuordnen =
      [.ausgeschlossen, .ausgeschlossen, .ausgeschlossen, .ausgeschlossen, .ausgeschlossen, .ausgeschlossen, .ausgeschlossen,
        .ausgeschlossen, .ausgeschlossen, .ausgeschlossen, .ausgeschlossen, .ausgeschlossen, .ausgeschlossen, .ausgeschlossen,
        .nichtGeregelt, .nichtGeregelt] ∧
    Sozialklage67.musterAlleGegenstaende.map vergleichZulaessig =
      [.besteht, .besteht, .besteht, .besteht, .besteht, .besteht, .besteht, .besteht, .besteht, .besteht, .besteht, .besteht, .besteht,
        .besteht, .nichtGeregelt, .nichtGeregelt] ∧
    klageErlaubtNachAenderung .leistungsanspruch true true false .nein = .ja ∧
    klageErlaubtNachAenderung .leistungsanspruch false true false .nein = .nein ∧
    klageErlaubtNachAenderung .leistungsanspruch true false false .nein = .nein ∧
    klageErlaubtNachAenderung .leistungsanspruch false true true .nein = .ja ∧
    klageErlaubtNachAenderung .sozialhilfeErsatz true true false .nein = .offen := by
  decide +kernel

/-- **Satz (Eingaben):** die weiteren Regeln für jede Eingabe. -/
theorem asgg_eingaben75 :
    [(true, true), (true, false), (false, true), (false, false)].map (fun p => vorlaeufigeLeistung p.1 p.2) =
      [.besteht, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt] ∧
    sachverstaendigenZurVerhandlungLaden .ja = .nein ∧
    sachverstaendigenZurVerhandlungLaden .nein = .ja ∧
    reihenfolge false = [.ehegatte, .leiblicheKinder, .wahlkinder, .stiefkinder, .eltern, .geschwister] ∧
    reihenfolge true = [.ehegatte, .leiblicheKinder, .wahlkinder, .stiefkinder, .schwiegerkinder, .eltern, .geschwister] ∧
    massgabeBPGG ⟨2023, 12, 22⟩ true true = .offen ∧ massgabeBPGG ⟨2023, 12, 23⟩ true true = .nein ∧
    massgabeBPGG ⟨2027, 1, 1⟩ true false = .ja ∧ massgabeBPGG ⟨2027, 1, 1⟩ false false = .nein ∧
    [Gegenstand.angehoerigenbonus, .kinderbetreuungsgeld, .versicherungszeiten].map geldbetragNoetig = [.nein, .nein, .offen] ∧
    [(true, true), (true, false), (false, true), (false, false)].map (fun p => imGesetzlichenAusmassGenuegt p.1 p.2) =
      [.besteht, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt] ∧
    gradNoetig true = .ausgeschlossen ∧ gradNoetig false = .nichtGeregelt ∧ monateNoetig true = .ausgeschlossen ∧
    monateNoetig false = .nichtGeregelt ∧ gesetzlichesAusmass 3 5 = 5 ∧ gesetzlichesAusmass 5 3 = 5 ∧
    [(true, true), (true, false), (false, true), (false, false)].map (fun p => eventualbegehrenFeststellung p.1 p.2) =
      [false, true, false, false] ∧
    weiterleitungRechtzeitig 100 114 = true ∧ weiterleitungRechtzeitig 100 115 = false ∧
    [(true, true), (true, false), (false, true), (false, false)].map (fun p => gestaendnisAnwendbar p.1 p.2) =
      [true, true, true, false] ∧
    beweislastBeimBeklagten .kostenersatzVersicherter false = true ∧ beweislastBeimBeklagten .leistungsanspruch true = true ∧
    [(true, true), (true, false), (false, true), (false, false)].map (fun p => sachverstaendigerAusgeschlossen p.1 p.2) =
      [true, true, true, false] := by
  decide +kernel

end AustrianLawLean.ASGG.Sozialverfahren75
