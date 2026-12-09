import AustrianLawLean.Grundlagen.Datum

/-!
# Luftverkehrsregeln 2014: Betrieb von Drohnen nach Höhe, Gewicht und Ort (§§ 17, 18, 18a, 18b LVR 2014)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Luftverkehrsregeln 2014 (LVR 2014, BGBl. II Nr. 297/2014, Gesetzesnummer 20008992; Verordnung des
Bundesministers für Verkehr, Innovation und Technologie und des Bundesministers für Landesverteidigung und Sport auf Grund von §§ 3, 4, 5, 7, 21, 120a, 121, 124, 131 und
145a LFG): § 17 (`NOR40211423`), § 18 (`NOR40268452`), § 18a (`NOR40244713`), § 18b (`NOR40268453`). Luftfahrtgesetz (LFG, Gesetzesnummer 10011306): § 173 (`NOR40280181`).
Eine Abfrage mit `--datum 2030-01-01` liefert für alle vier Paragraphen der LVR 2014 dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht.

**Rahmen.** Die Verordnung gilt für Klasse-1-Drohnen und für den Betrieb von „selbständig im Fluge verwendbarem zivilen Luftfahrtgerät“ (Drachen, Fesselballone, Raketen); für Drohnen der
Union gilt sie in den Absätzen 4 bis 8, die von „unbemannten Luftfahrzeugen“ allgemein sprechen. Die unionsrechtlichen Verordnungen (Durchführungsverordnung (EU) 2019/947 mit
den Kategorien „offen“, „speziell“, Art 15 geografische UAS-Gebiete, Art 16 Modellflugvereinigungen; Durchführungsverordnung (EU) Nr. 923/2012 „SERA“) stehen nicht im
RIS-Bundesrecht und sind nicht modelliert. Die LVR 2014 ist eine Verordnung auf Grund des LFG; ihre Verletzung ist nach § 169 Abs 1 Z 2 LFG strafbar (`LFG.Strafen`).

Zitate:
* **§ 18 Abs 1 LVR 2014:** „Der Betrieb von unbemannten Luftfahrzeugen der Klasse 1 (§ 24f LFG) und von selbständig im Fluge verwendbarem zivilen Luftfahrtgerät (wie
  Drachen, Fesselballone, Raketen und dergleichen) in Höhen von 120 m über Grund aufwärts oder unter Umständen, unter denen mit einem Überfliegen der Bundesgrenzen
  gerechnet werden muss, ist unbeschadet anderer Bestimmungen nur mit Bewilligung der zuständigen Behörde zulässig.“
* **§ 18 Abs 2 und 3 LVR 2014:** „Der Betrieb von selbständig im Fluge verwendbarem zivilen Luftfahrtgerät über dicht besiedelten Gebieten oder über Menschenansammlungen
  im Freien ist unbeschadet anderer Bestimmungen nur mit Bewilligung der zuständigen Behörde zulässig. (3) Der Betrieb von selbständig im Fluge verwendbarem zivilen
  Luftfahrtgerät über feuer- oder explosionsgefährdeten Industriegeländen ist verboten.“
* **§ 18 Abs 4 LVR 2014:** „Der Betrieb von unbemannten Luftfahrzeugen und selbständig im Fluge verwendbarem zivilen Luftfahrtgerät innerhalb der im Anhang E mit räumlichen
  Grenzen festgelegten Flugplatzzonen ist unbeschadet anderer Bestimmungen nur mit Bewilligung der zuständigen Behörde zulässig.“
* **§ 18 Abs 5 Satz 1 und 3 LVR 2014:** „Bei einem Flugplatz ohne Flugplatzzone ist der Betrieb von unbemannten Luftfahrzeugen und selbständig im Fluge verwendbarem zivilen
  Luftfahrtgerät innerhalb eines im Anhang E Teil B festgelegten Umkreises um den Flugplatzbezugspunkt grundsätzlich nur außerhalb der Betriebszeiten zulässig. […] Während
  der Betriebszeiten des Flugplatzes ist der Betrieb unbemannter Luftfahrzeuge nur zulässig 1. durch anerkannte Einsatzorganisationen, durch Gesundheitsorganisationen zur
  Akutversorgung und durch Katastrophenschutzbehörden der Länder jeweils im Rahmen ihres gesetzlichen oder statutarischen Aufgabenbereiches, oder 2. mit einer
  Betriebsgenehmigung für die Betriebskategorie […]“ (Z 2 bis 4 verweisen auf Genehmigungen nach dem Unionsrecht).
* **§ 18 Abs 6 LVR 2014:** „Der Betrieb von unbemannten Luftfahrzeugen und selbständig im Fluge verwendbarem zivilen Luftfahrtgerät (sofern nicht gemäß § 128 LFG verboten)
  innerhalb von Kontrollzonen ist nur mit Zustimmung der in Betracht kommenden Flugverkehrskontrollstelle zulässig. Ausgenommen davon ist 1. der Betrieb von unbemannten
  Luftfahrzeugen mit einer höchstzulässigen Startmasse von weniger als 250 g bis zu einer maximalen Flughöhe von 30 Meter über Grund, oder 2. der Betrieb von unbemannten
  Luftfahrzeugen innerhalb von Modellflugplätzen, die zum Zeitpunkt der Festlegung einer Kontrollzone bereits bestanden haben, insoweit eine Ausweisung als geografisches
  UAS-Gebiet gemäß Art. 15 und eine Genehmigung nach Art. 16 der Durchführungsverordnung (EU) 2019/947 vorliegen.“
* **§ 18 Abs 7 Satz 1 LVR 2014:** „Bewilligungen und Zustimmungen gemäß Abs. 1, 2, 4, 5 und 6 dürfen nur erteilt werden, wenn durch den Betrieb weder das öffentliche Interesse der
  Sicherheit der Luftfahrt noch Personen oder Sachen auf der Erde gefährdet werden.“
* **§ 18 Abs 8 LVR 2014:** „Der Betrieb von unbemannten Luftfahrzeugen und von selbständig im Fluge verwendbarem zivilen Luftfahrtgerät innerhalb von militärischen
  Nahkontrollbezirken, militärischen Kontrollzonen und militärischen Flugplatzverkehrszonen ist nur mit Zustimmung der örtlich zuständigen Militärflugleitung zulässig.“
* **§ 18 Abs 9 LVR 2014 (Auszug):** „[…] sind die Bestimmungen dieses Paragrafen auf den Betrieb von unbemannten Luftfahrzeugen kumulativ anzuwenden.“
* **§ 18a LVR 2014:** „Beim Betrieb unbemannter Luftfahrzeuge ist auf die weiteren Teilnehmer des Luftverkehrs zu achten. Unbemannte Luftfahrzeuge haben anderen Luftfahrzeugen
  stets auszuweichen, wobei unbemannte Luftfahrzeuge gegenüber allen anderen Luftfahrzeugen Nachrang haben.“
* **§ 18b Z 7 LVR 2014:** „Sicherheitszonen von Militärflugplätzen gemäß Verordnungen der Bundesministerin bzw. des Bundesministers für Landesverteidigung, in welchen der Betrieb von
  unbemannten Luftfahrzeugen mit Bewilligung gemäß § 24f Abs. 6 LFG zulässig ist (Kategorie 7).“
* **§ 17 Abs 1 Satz 2 und Abs 2 LVR 2014:** „Unbemannte Wetterballone dürfen nur mit Genehmigung der zuständigen Behörde betrieben werden. […] Der Betrieb sonstiger unbemannter Freiballone ist nur
  mit Genehmigung der zuständigen Behörde zulässig. Darüber hinaus ist für jeden Flug eines unbemannten Freiballons im kontrollierten Luftraum die Zustimmung der zuständigen
  Flugverkehrskontrollstelle – innerhalb militärisch reservierter Bereiche der Militärflugleitung – einzuholen. Auf nicht kontrollierten Flugplätzen und in deren Nähe ist der Flug
  eines unbemannten Freiballons nur zulässig, wenn der Flugplatzbetriebsleiter zugestimmt hat.“
* **§ 173 Abs 49 LFG (Auszug):** „Gleichzeitig tritt § 24f Abs. 6 außer Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "LVR 2014 §18" --gericht Vwgh` und `--gericht Justiz`: 0 Treffer; beim Bundesverwaltungsgericht nennt eine Entscheidung vom 5. Mai 2026 (W603 2342711-1, `ECLI:AT:BVWG:2026:W603.2342711.1.00`) § 169 LFG und Anhang B der
LVR 2014 (Flugbeschränkungsgebiete); es ist ein Entscheidungstext, kein Rechtssatz, und wird hier nicht ausgewertet. Keine Rechtsprechung zu den Höhen-, Gewichts- und Zonengrenzen gefunden.

## Annahmen (Lesart)

* **Geltungsbereich der einzelnen Absätze.** Das Modell wendet Abs 1 auf Drohnen der Klasse 1 und auf Luftfahrtgerät an (Wortlaut: „unbemannten Luftfahrzeugen der Klasse 1 […] und
  […] Luftfahrtgerät“), Abs 2 und 3 nur auf Luftfahrtgerät, Abs 4, 5, 6 und 8 auf alle Drohnen und Luftfahrtgerät. Ob Abs 1 über § 24j Abs 9 LFG (`NOR40280183`) auch auf Drohnen nach Unionsrecht
  durchgreift („gelten diese nationalen Bestimmungen, mit Ausnahme des § 24f Abs. 1 bis 3 und des § 24g, auch für unbemannte Luftfahrzeuge im Sinne der unionsrechtlichen Regelungen“)
  oder ob dort nur die 120 m des Unionsrechts gelten, ist offen; das Modell gibt für `sonstigesUAS` bei Abs 1 kein Erfordernis (**Lesart**; Kandidat für ein Issue).
* **„von 120 m über Grund aufwärts“** heißt: ab 120 m einschließlich (nicht erst über 120 m). Beim Ausnahmetatbestand des Abs 6 Z 1 heißt „weniger als 250 g“: unter 250 g, und „bis zu einer maximalen
  Flughöhe von 30 Meter“: bis einschließlich 30 m.
* **Die Ausnahmen des Abs 6 Z 1 und Z 2** gelten nur für unbemannte Luftfahrzeuge, nicht für Luftfahrtgerät (Drachen): beide Ziffern sprechen vom „Betrieb von unbemannten
  Luftfahrzeugen“. Ein Drachen im Modellflugplatz bleibt deshalb nach dem Wortlaut zustimmungspflichtig (**Lesart**: ob der Verordnungsgeber das so wollte, ist offen). Die Startmasse in Gramm
  ist die höchstzulässige Startmasse. Dass der Modellflugplatz vor der Festlegung der Kontrollzone bestand und ausgewiesen und genehmigt ist, ist Parameter (`modellflugplatzAusnahme`).
* **Abs 5.** Das Modell nennt für die Betriebszeiten nur, dass Berechtigung (Z 1 bis 4) nötig ist (`betriebszeitenBerechtigung`); ob jemand berechtigt ist, ist Parameter.
* **Das Ergebnis** „Paragraph 18 erfüllt“ heißt nur, dass diese Verordnungsstelle nichts mehr verlangt; Unionsrecht, § 24m LFG, Flugbeschränkungsgebiete (Anhang B) und andere Bestimmungen bleiben
  (Abs 9: kumulative Anwendung).

## Befunde

* `abs1_grenze_120`: Eine Drohne der Klasse 1 braucht ab 120 m über Grund eine Bewilligung, bei 119 m nicht (`hoehe_monoton`: wer niedriger eine Bewilligung braucht, braucht sie höher
  erst recht).
* `kleine_drohne_in_kontrollzone`: In einer Kontrollzone braucht eine Drohne unter 250 g und bis einschließlich 30 m keine Zustimmung der Flugverkehrskontrollstelle; bei 250 g oder bei 31 m
  schon. Luftfahrtgerät hat diese Ausnahme und die des Modellflugplatzes nie (`luftfahrtgeraet_ohne_ausnahme`).
* `kumulativ`: Liegt ein Flug in mehreren Zonen, gelten alle Erfordernisse nebeneinander (Abs 9).
* `kategorie7_verweis_ins_leere`: § 18b Z 7 LVR 2014 verweist auf § 24f Abs 6 LFG; diese Bestimmung ist seit 1. Oktober 2026 aufgehoben (§ 173 Abs 49 LFG), seither gibt es § 24m LFG (Zustimmung der
  Militärflugleitung, `LFG.Gebiete`). Die Verordnung ist dazu bis zum Stichtag nicht angepasst; das Modell zeigt den Verweis, ordnet ihn aber nicht um.
* `unbemannt_weicht_aus`: Gegenüber bemannten Luftfahrzeugen weicht die Drohne immer aus; zwischen zwei Drohnen sagt § 18a nichts Eindeutiges (`unbemanntGegenUnbemannt`).

## Nicht modelliert

* Die Anhänge A bis E (Lage der Kontrollzonen, Flugplatzzonen, Umkreise, Modellflugplätze), die Betriebszeiten der Flugplätze, Unionsrecht, Flugbeschränkungsgebiete (Anhang B), Betriebsverbote nach § 128 LFG,
  Bewilligungs- und Zustimmungsverfahren (Abs 7: Gefährdungsprüfung ist Parameter), Auflagen, Ausnahmen für Einsatzorganisationen im Einzelnen, Ballone außer der Genehmigungspflicht (§ 17),
  Abs 9 über andere Beschränkungen und Strafbarkeit (`LFG.Strafen`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LFG.Luftverkehrsregeln

open AustrianLawLean.Grundlagen (Datum)

/-! ## § 18: Betrieb nach Gegenstand, Höhe, Gewicht und Gebiet -/

/-- Worauf sich § 18 LVR 2014 bezieht. -/
inductive Gegenstand where
  /-- Unbemanntes Luftfahrzeug der Klasse 1 (§ 24f LFG). -/
  | klasse1
  /-- Sonstiges unbemanntes Luftfahrzeug (nach Unionsrecht oder Klasse 2): Abs 1 und 2 nicht anwendbar (Lesart, siehe Kopf). -/
  | sonstigesUAS
  /-- Selbständig im Fluge verwendbares ziviles Luftfahrtgerät (Drachen, Fesselballone, Raketen). -/
  | luftfahrtgeraet
  deriving DecidableEq, Repr

/-- Ein Flug mit den Tatsachen, die § 18 verwendet. -/
structure Flug where
  /-- Was fliegt. -/
  gegenstand : Gegenstand
  /-- Flughöhe über Grund in Metern. -/
  hoeheM : Nat
  /-- Höchstzulässige Startmasse in Gramm. -/
  startmasseG : Nat
  /-- Es muss mit einem Überfliegen der Bundesgrenzen gerechnet werden (Abs 1). -/
  grenzueberflugErwartet : Bool := false
  /-- Über dicht besiedeltem Gebiet oder über einer Menschenansammlung im Freien (Abs 2). -/
  dichtBesiedeltOderMenschenansammlung : Bool := false
  /-- Über feuer- oder explosionsgefährdetem Industriegelände (Abs 3). -/
  feuerOderExplosionsIndustrie : Bool := false
  /-- Innerhalb einer Flugplatzzone nach Anhang E (Abs 4). -/
  inFlugplatzzone : Bool := false
  /-- Im Umkreis eines Flugplatzes ohne Flugplatzzone (Abs 5). -/
  imUmkreisOhneZone : Bool := false
  /-- Während der Betriebszeiten des Flugplatzes (Abs 5). -/
  waehrendBetriebszeiten : Bool := false
  /-- Innerhalb einer Kontrollzone (Abs 6). -/
  inKontrollzone : Bool := false
  /-- Innerhalb eines bereits vor der Kontrollzone bestehenden Modellflugplatzes mit Ausweisung und Genehmigung (Abs 6 Z 2; gilt nur für unbemannte Luftfahrzeuge, nicht für Luftfahrtgerät). -/
  modellflugplatzAusnahme : Bool := false
  /-- Innerhalb militärischer Nahkontrollbezirke, Kontrollzonen oder Flugplatzverkehrszonen (Abs 8). -/
  inMilitaerischerZone : Bool := false
  deriving DecidableEq, Repr

/-- Was § 18 für einen Flug verlangt. -/
inductive Erfordernis where
  /-- Bewilligung der zuständigen Behörde nach dem angegebenen Absatz (1, 2 oder 4). -/
  | bewilligung (absatz : Nat)
  /-- Betrieb verboten (Abs 3). -/
  | verboten
  /-- Zustimmung der Flugverkehrskontrollstelle (Abs 6). -/
  | zustimmungFlugverkehrskontrollstelle
  /-- Zustimmung der örtlich zuständigen Militärflugleitung (Abs 8). -/
  | zustimmungMilitaerflugleitung
  /-- Während der Betriebszeiten nur mit einer Berechtigung nach Abs 5 Satz 3 (Einsatzorganisation oder Genehmigung nach Unionsrecht). -/
  | betriebszeitenBerechtigung
  /-- Genehmigung der zuständigen Behörde (§ 17, Freiballone). -/
  | genehmigung
  /-- Zustimmung des Flugplatzbetriebsleiters (§ 17 Abs 2). -/
  | zustimmungFlugplatzbetriebsleiter
  deriving DecidableEq, Repr

/-- § 18 Abs 1: Klasse 1 und Luftfahrtgerät: ab 120 m über Grund oder bei erwartetem Überfliegen der Bundesgrenzen Bewilligung. -/
def abs1 (f : Flug) : Bool :=
  (f.gegenstand == .klasse1 || f.gegenstand == .luftfahrtgeraet) && (decide (120 ≤ f.hoeheM) || f.grenzueberflugErwartet)

/-- § 18 Abs 2: Luftfahrtgerät über dicht besiedeltem Gebiet oder über einer Menschenansammlung im Freien: Bewilligung. -/
def abs2 (f : Flug) : Bool := f.gegenstand == .luftfahrtgeraet && f.dichtBesiedeltOderMenschenansammlung

/-- § 18 Abs 3: Luftfahrtgerät über feuer- oder explosionsgefährdeten Industriegeländen: verboten. -/
def abs3 (f : Flug) : Bool := f.gegenstand == .luftfahrtgeraet && f.feuerOderExplosionsIndustrie

/-- § 18 Abs 4: Innerhalb einer Flugplatzzone: Bewilligung. -/
def abs4 (f : Flug) : Bool := f.inFlugplatzzone

/-- § 18 Abs 5: Im Umkreis eines Flugplatzes ohne Flugplatzzone während der Betriebszeiten nur mit Berechtigung. -/
def abs5 (f : Flug) : Bool := f.imUmkreisOhneZone && f.waehrendBetriebszeiten

/-- § 18 Abs 6 Z 1: Ausgenommen sind unbemannte Luftfahrzeuge unter 250 g Startmasse bis einschließlich 30 m über Grund. -/
def kleineDrohneAusnahme (f : Flug) : Bool :=
  f.gegenstand != .luftfahrtgeraet && decide (f.startmasseG < 250) && decide (f.hoeheM ≤ 30)

/-- § 18 Abs 6 Z 2: Ausgenommen ist der Betrieb von unbemannten Luftfahrzeugen (nicht Luftfahrtgerät) im Modellflugplatz mit Ausweisung und Genehmigung. -/
def modellflugplatzAusnahmeGilt (f : Flug) : Bool := f.gegenstand != .luftfahrtgeraet && f.modellflugplatzAusnahme

/-- § 18 Abs 6: In Kontrollzonen Zustimmung der Flugverkehrskontrollstelle, außer bei den Ausnahmen der Z 1 und Z 2. -/
def abs6 (f : Flug) : Bool := f.inKontrollzone && !kleineDrohneAusnahme f && !modellflugplatzAusnahmeGilt f

/-- § 18 Abs 8: In militärischen Zonen Zustimmung der Militärflugleitung. -/
def abs8 (f : Flug) : Bool := f.inMilitaerischerZone

/-- § 18 Abs 1 bis 6, 8 und 9: Alle Erfordernisse für einen Flug, kumulativ (Abs 9). -/
def erfordernisse (f : Flug) : List Erfordernis :=
  (if abs1 f then [Erfordernis.bewilligung 1] else []) ++
  (if abs2 f then [Erfordernis.bewilligung 2] else []) ++
  (if abs3 f then [Erfordernis.verboten] else []) ++
  (if abs4 f then [Erfordernis.bewilligung 4] else []) ++
  (if abs5 f then [Erfordernis.betriebszeitenBerechtigung] else []) ++
  (if abs6 f then [Erfordernis.zustimmungFlugverkehrskontrollstelle] else []) ++
  (if abs8 f then [Erfordernis.zustimmungMilitaerflugleitung] else [])

/-- Ergebnis der Prüfung eines Flugs an § 18. -/
inductive Ergebnis where
  /-- Der Betrieb ist nach Abs 3 verboten. -/
  | verboten
  /-- Diese Erfordernisse sind nicht erfüllt. -/
  | erlaubnisFehlt (fehlend : List Erfordernis)
  /-- § 18 verlangt nichts weiter (Unionsrecht und andere Vorschriften bleiben). -/
  | paragraph18Erfuellt
  deriving DecidableEq, Repr

/-- § 18 LVR 2014: Prüfung mit den vorhandenen Erlaubnissen `hat` (Bewilligungen, Zustimmungen, Berechtigungen). -/
def pruefe (f : Flug) (hat : List Erfordernis) : Ergebnis :=
  if Erfordernis.verboten ∈ erfordernisse f then .verboten
  else
    match (erfordernisse f).filter (fun x => !hat.contains x) with
    | [] => .paragraph18Erfuellt
    | l => .erlaubnisFehlt l

/-- Befund: Ab 120 m über Grund braucht eine Drohne der Klasse 1 eine Bewilligung, bei 119 m nicht (Abs 1 „von 120 m über Grund aufwärts“). -/
theorem abs1_grenze_120 :
    erfordernisse { gegenstand := .klasse1, hoeheM := 119, startmasseG := 900 } = [] ∧
    erfordernisse { gegenstand := .klasse1, hoeheM := 120, startmasseG := 900 } = [.bewilligung 1] := by
  decide

/-- Befund: Wer in geringerer Höhe eine Bewilligung nach Abs 1 braucht, braucht sie in jeder größeren Höhe erst recht. -/
theorem hoehe_monoton (f : Flug) (h : Nat) (hh : f.hoeheM ≤ h) :
    abs1 f = true → abs1 { f with hoeheM := h } = true := by
  intro h1
  simp only [abs1, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at h1 ⊢
  obtain ⟨hg, hh1⟩ := h1
  refine ⟨hg, ?_⟩
  rcases hh1 with hh1 | hh1
  · left
    omega
  · right
    exact hh1

/-- Befund: Die kleine Drohne (unter 250 g, bis einschließlich 30 m) braucht in der Kontrollzone keine Zustimmung; bei 250 g oder 31 m schon. -/
theorem kleine_drohne_in_kontrollzone :
    erfordernisse { gegenstand := .sonstigesUAS, hoeheM := 30, startmasseG := 249, inKontrollzone := true } = [] ∧
    erfordernisse { gegenstand := .sonstigesUAS, hoeheM := 30, startmasseG := 250, inKontrollzone := true } =
      [.zustimmungFlugverkehrskontrollstelle] ∧
    erfordernisse { gegenstand := .sonstigesUAS, hoeheM := 31, startmasseG := 249, inKontrollzone := true } =
      [.zustimmungFlugverkehrskontrollstelle] := by
  decide

/-- Befund: Die Ausnahmen des Abs 6 gelten nicht für Luftfahrtgerät: ein Drachen in der Kontrollzone braucht immer die Zustimmung, auch im Modellflugplatz (Lesart nach dem Wortlaut „unbemannte Luftfahrzeuge“). -/
theorem luftfahrtgeraet_ohne_ausnahme (f : Flug) (hg : f.gegenstand = .luftfahrtgeraet) (hk : f.inKontrollzone = true) :
    abs6 f = true := by
  simp [abs6, kleineDrohneAusnahme, modellflugplatzAusnahmeGilt, hg, hk]

/-- Befund (Abs 9, kumulativ): Liegt ein Flug in einer Flugplatzzone, einer Kontrollzone ohne Ausnahme und einer militärischen Zone, so gelten alle drei Erfordernisse nebeneinander. -/
theorem kumulativ (f : Flug) (h4 : abs4 f = true) (h6 : abs6 f = true) (h8 : abs8 f = true) :
    Erfordernis.bewilligung 4 ∈ erfordernisse f ∧ Erfordernis.zustimmungFlugverkehrskontrollstelle ∈ erfordernisse f ∧
    Erfordernis.zustimmungMilitaerflugleitung ∈ erfordernisse f := by
  simp [erfordernisse, h4, h6, h8]

/-- Beispiele: jeder Ausgang von `pruefe` kommt vor. Ein Drachen über einem explosionsgefährdeten Industriegelände: verboten, auch mit allen Bewilligungen. Eine Klasse-1-Drohne in 150 m Höhe: ohne
    Bewilligung fehlt sie, mit Bewilligung ist § 18 erfüllt. In der Flugplatzzone und in der Kontrollzone fehlen beide Erlaubnisse; liegt nur eine vor, fehlt die andere. -/
theorem pruefe_beispiele :
    pruefe { gegenstand := .luftfahrtgeraet, hoeheM := 10, startmasseG := 3000, feuerOderExplosionsIndustrie := true }
      [.bewilligung 1, .bewilligung 2, .bewilligung 4] = .verboten ∧
    pruefe { gegenstand := .klasse1, hoeheM := 150, startmasseG := 900 } [] = .erlaubnisFehlt [.bewilligung 1] ∧
    pruefe { gegenstand := .klasse1, hoeheM := 150, startmasseG := 900 } [.bewilligung 1] = .paragraph18Erfuellt ∧
    pruefe { gegenstand := .sonstigesUAS, hoeheM := 50, startmasseG := 900, inFlugplatzzone := true, inKontrollzone := true } [] =
      .erlaubnisFehlt [.bewilligung 4, .zustimmungFlugverkehrskontrollstelle] ∧
    pruefe { gegenstand := .sonstigesUAS, hoeheM := 50, startmasseG := 900, inFlugplatzzone := true, inKontrollzone := true }
      [.bewilligung 4] = .erlaubnisFehlt [.zustimmungFlugverkehrskontrollstelle] ∧
    pruefe { gegenstand := .sonstigesUAS, hoeheM := 50, startmasseG := 900 } [] = .paragraph18Erfuellt := by
  decide

/-- Beispiele zu den übrigen Absätzen: Luftfahrtgerät über einer Menschenansammlung braucht eine Bewilligung (Abs 2); im Umkreis eines Flugplatzes ohne Zone gilt während der Betriebszeiten die
    Beschränkung des Abs 5, außerhalb nicht; in einer militärischen Zone Zustimmung der Militärflugleitung (Abs 8); ein erwartetes Überfliegen der Grenze löst Abs 1 schon in 10 m Höhe aus. -/
theorem erfordernisse_beispiele :
    erfordernisse { gegenstand := .luftfahrtgeraet, hoeheM := 10, startmasseG := 3000, dichtBesiedeltOderMenschenansammlung := true } = [.bewilligung 2] ∧
    erfordernisse { gegenstand := .sonstigesUAS, hoeheM := 50, startmasseG := 900, imUmkreisOhneZone := true, waehrendBetriebszeiten := true } = [.betriebszeitenBerechtigung] ∧
    erfordernisse { gegenstand := .sonstigesUAS, hoeheM := 50, startmasseG := 900, imUmkreisOhneZone := true } = [] ∧
    erfordernisse { gegenstand := .sonstigesUAS, hoeheM := 50, startmasseG := 900, inMilitaerischerZone := true } = [.zustimmungMilitaerflugleitung] ∧
    erfordernisse { gegenstand := .klasse1, hoeheM := 10, startmasseG := 900, grenzueberflugErwartet := true } = [.bewilligung 1] ∧
    erfordernisse { gegenstand := .sonstigesUAS, hoeheM := 500, startmasseG := 900 } = [] ∧
    erfordernisse { gegenstand := .sonstigesUAS, hoeheM := 50, startmasseG := 900, inKontrollzone := true, modellflugplatzAusnahme := true } = [] := by
  decide

/-! ## § 17: unbemannte Freiballone -/

/-- § 17 LVR 2014: Erfordernisse für einen unbemannten Freiballon (Wetterballon oder sonstiger): Genehmigung der zuständigen Behörde; im kontrollierten Luftraum Zustimmung der Flugverkehrskontrollstelle (innerhalb militärisch
    reservierter Bereiche der Militärflugleitung); auf nicht kontrollierten Flugplätzen und in deren Nähe Zustimmung des Flugplatzbetriebsleiters. -/
def ballonErfordernisse (kontrollierterLuftraum militaerischReserviert nichtKontrollierterFlugplatzNaehe : Bool) : List Erfordernis :=
  [Erfordernis.genehmigung] ++
  (if kontrollierterLuftraum then
    [if militaerischReserviert then Erfordernis.zustimmungMilitaerflugleitung else Erfordernis.zustimmungFlugverkehrskontrollstelle]
   else []) ++
  (if nichtKontrollierterFlugplatzNaehe then [Erfordernis.zustimmungFlugplatzbetriebsleiter] else [])

/-- Befund: Ein unbemannter Freiballon braucht immer eine Genehmigung. -/
theorem ballon_immer_genehmigung (k m n : Bool) : Erfordernis.genehmigung ∈ ballonErfordernisse k m n := by
  simp [ballonErfordernisse]

/-- Beispiele: Im freien Luftraum fern von Flugplätzen nur die Genehmigung; im kontrollierten Luftraum zusätzlich die Zustimmung der Flugverkehrskontrollstelle, im militärisch reservierten Bereich der
    Militärflugleitung; bei einem nicht kontrollierten Flugplatz die des Betriebsleiters. -/
theorem ballon_beispiele :
    ballonErfordernisse false false false = [.genehmigung] ∧
    ballonErfordernisse true false false = [.genehmigung, .zustimmungFlugverkehrskontrollstelle] ∧
    ballonErfordernisse true true false = [.genehmigung, .zustimmungMilitaerflugleitung] ∧
    ballonErfordernisse false false true = [.genehmigung, .zustimmungFlugplatzbetriebsleiter] := by
  decide

/-! ## § 18a: Ausweichen -/

/-- Art des Luftfahrzeugs für § 18a. -/
inductive Art where
  /-- Unbemanntes Luftfahrzeug. -/
  | unbemannt
  /-- Anderes Luftfahrzeug. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Ergebnis zu § 18a. -/
inductive Ausweichen where
  /-- Das erste Luftfahrzeug muss ausweichen (Nachrang). -/
  | mussAusweichen
  /-- Das erste Luftfahrzeug hat Vorrang vor dem zweiten (unbemannt). -/
  | hatVorrang
  /-- Zwei unbemannte Luftfahrzeuge: § 18a sagt dazu nichts Eindeutiges („anderen Luftfahrzeugen“). -/
  | unbemanntGegenUnbemannt
  /-- Kein unbemanntes Luftfahrzeug beteiligt: § 18a gilt nicht. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 18a LVR 2014: Unbemannte Luftfahrzeuge weichen anderen Luftfahrzeugen stets aus und haben Nachrang. -/
def ausweichen (ich andere : Art) : Ausweichen :=
  match ich, andere with
  | .unbemannt, .sonstiges => .mussAusweichen
  | .sonstiges, .unbemannt => .hatVorrang
  | .unbemannt, .unbemannt => .unbemanntGegenUnbemannt
  | .sonstiges, .sonstiges => .nichtErfasst

/-- Befund: Wer ausweichen muss, dem weicht das andere Luftfahrzeug nicht aus: Pflicht und Vorrang sind spiegelbildlich. -/
theorem unbemannt_weicht_aus (a b : Art) :
    ausweichen a b = .mussAusweichen ↔ ausweichen b a = .hatVorrang := by
  cases a <;> cases b <;> decide

/-- Beispiele: jeder Ausgang kommt vor. -/
theorem ausweichen_beispiele :
    ausweichen .unbemannt .sonstiges = .mussAusweichen ∧ ausweichen .sonstiges .unbemannt = .hatVorrang ∧
    ausweichen .unbemannt .unbemannt = .unbemanntGegenUnbemannt ∧ ausweichen .sonstiges .sonstiges = .nichtErfasst := by
  decide

/-! ## § 18b: Kategorien der geografischen UAS-Gebiete -/

/-- Die sieben Kategorien des § 18b. -/
inductive Gebietskategorie where
  /-- Kategorie 1: Gebiete bei Modellflugplätzen (Genehmigung nach Art 16 der Durchführungsverordnung (EU) 2019/947). -/
  | modellflugplatz
  /-- Kategorie 2: Gebiete bei Flugplätzen ohne Flugplatzzone (Bedingungen des § 18 Abs 5). -/
  | flugplatzOhneZone
  /-- Kategorie 3: Flugbeschränkungsgebiete (Bedingungen je Gebiet). -/
  | flugbeschraenkungsgebiet
  /-- Kategorie 4: Kontrollzonen (Bedingungen des § 18 Abs 6). -/
  | kontrollzone
  /-- Kategorie 5: Flugplatzzonen (Bewilligung nach § 18 Abs 4). -/
  | flugplatzzone
  /-- Kategorie 6: militärische Nahkontrollbezirke, Kontrollzonen, Flugplatzverkehrszonen und militärische Luftraumbeschränkungen. -/
  | militaerisch
  /-- Kategorie 7: Sicherheitszonen von Militärflugplätzen (Bewilligung nach § 24f Abs 6 LFG laut Wortlaut). -/
  | sicherheitszoneMilitaerflugplatz
  deriving DecidableEq, Repr

/-- Die Nummer der Kategorie (1 bis 7). -/
def Gebietskategorie.nummer : Gebietskategorie → Nat
  | .modellflugplatz => 1
  | .flugplatzOhneZone => 2
  | .flugbeschraenkungsgebiet => 3
  | .kontrollzone => 4
  | .flugplatzzone => 5
  | .militaerisch => 6
  | .sicherheitszoneMilitaerflugplatz => 7

/-- § 173 Abs 49 LFG: Der Tag, an dem § 24f Abs 6 LFG außer Kraft tritt: 1. Oktober 2026. -/
def aufhebungAbs6 : Datum := ⟨2026, 10, 1⟩

/-- Verweist § 18b Z 7 LVR 2014 an einem Tag auf eine aufgehobene Bestimmung? Ab dem Tag der Aufhebung des § 24f Abs 6 LFG ja. -/
def kategorie7VerweisAufgehoben (heute : Datum) : Bool := Datum.le aufhebungAbs6 heute

/-- Befund: Der Verweis der Kategorie 7 geht seit 1. Oktober 2026 ins Leere (am Stichtag 9. Dezember 2026), vorher nicht. -/
theorem kategorie7_verweis_ins_leere :
    kategorie7VerweisAufgehoben ⟨2026, 12, 9⟩ = true ∧ kategorie7VerweisAufgehoben ⟨2026, 10, 1⟩ = true ∧
    kategorie7VerweisAufgehoben ⟨2026, 9, 30⟩ = false := by
  decide

/-- Beispiele zur Nummerierung: die Zonen der Absätze 4 und 6 sind die Kategorien 5 und 4; die Nummern 1 bis 7 kommen je einmal vor. -/
theorem kategorie_beispiele :
    Gebietskategorie.nummer .flugplatzzone = 5 ∧ Gebietskategorie.nummer .kontrollzone = 4 ∧
    Gebietskategorie.nummer .modellflugplatz = 1 ∧ Gebietskategorie.nummer .flugplatzOhneZone = 2 ∧
    Gebietskategorie.nummer .flugbeschraenkungsgebiet = 3 ∧ Gebietskategorie.nummer .militaerisch = 6 ∧
    Gebietskategorie.nummer .sicherheitszoneMilitaerflugplatz = 7 := by
  decide

end AustrianLawLean.LFG.Luftverkehrsregeln
