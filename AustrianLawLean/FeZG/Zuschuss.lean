import AustrianLawLean.Grundlagen.Wertung

/-!
# Fernsprechentgeltzuschuss: Anspruch, Befristung und Erstattungsdeckel (FeZG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 29. Dezember 2026 (Gesetzesnummer `20001056`, Kurzbezeichnung FeZG,
BGBl. I Nr. 142/2000, zuletzt geändert durch BGBl. I Nr. 112/2023). Modelliert ist die Fassung ab 1. Jänner 2024
(§ 16 Abs 8 setzt § 3 Abs 2, § 6, § 9, § 10 Abs 2 und § 11 in der Fassung BGBl. I Nr. 112/2023 mit 1. Jänner 2024
in Kraft). Dokumentnummern: § 3 `NOR40254978` (Fassung ab 1. 1. 2024), § 5 `NOR40125549`, § 10 `NOR40254983`
(Abs 2 mit demselben Betrag wie in `NOR40125552`), § 13 `NOR40013765`, § 16 `NOR40254987`.
Frühere Fassung von § 3 (31. 12. 2010 bis 31. 12. 2023, `NOR40125547`): Abs 2 zählt Z 1 bis 8 auf und endet mit
demselben Schlussteil zur 12-%-Grenze; eine Z 9 (Lehrlinge) gab es nicht. Das Modell rechnet nur die Fassung ab 2024.

Zitate:
* **§ 3 Abs 1 Z 1 FeZG:** „Der Antragsteller darf nicht bereits für einen Zugang zum öffentlichen Kommunikationsnetz
  eine Zuschussleistung zum Fernsprechentgelt beziehen (Doppelbezugsverbot)“
* **§ 3 Abs 1 Z 4 FeZG:** „der Antragsteller muss volljährig sein.“
* **§ 3 Abs 2 Schlussteil FeZG** (nach der Aufzählung Z 1 bis 9): „sofern das Haushalts-Nettoeinkommen gemäß § 2 Abs. 2 und § 2 Abs. 3 dieser Personen
  den für die Gewährung einer Ausgleichszulage für einen Ein- oder Mehrpersonenhaushalt festgesetzten Richtsatz um nicht
  mehr als 12% übersteigt.“
* **§ 5 FeZG:** „Die Zuerkennung einer Zuschussleistung ist mit höchstens fünf Jahren zu befristen.“
* **§ 10 Abs 2 FeZG** (Auszug): „einen Betrag von jährlich bis zu 54 504 625 Euro zu erstatten.“
* **§ 13 FeZG** (`NOR40013765`, Auszug): „Sie treten längstens ein Jahr nach Inkrafttreten dieses Bundesgesetzes außer Kraft.“

## Lesarten

* **Antrag (§ 3 Abs 2 Satz 1 FeZG):** Das Modell setzt voraus, dass der Antrag gestellt ist (Annahme; der Antrag ist kein Feld).
* **Glaubhaftmachung (§ 3 Abs 2 Satz 1 FeZG):** Die Wertungen `nichtVorgeschoben` und `nichtGeschaeftlich` sind
  `ja`, wenn der Antragsteller glaubhaft gemacht hat, dass die Voraussetzung gegeben ist. `nein` heißt: nicht glaubhaft
  gemacht, also fehlt die Voraussetzung. `offen`: die Behörde hat noch nicht entschieden. Für Heime (Abs 3) verlangt der
  Wortlaut, dass Abs 1 ‚gegeben‘ ist; das Modell behandelt das wie Glaubhaftmachung (Lesart).
* **Volljährigkeit bei Heimen (§ 3 Abs 3 FeZG):** Z 4 passt auf eine natürliche Person. Für ein Heim wird Z 4 nicht
  geprüft (Lesart); die Tatsachen der Z 1 bis 3 gelten.
* **Einkommensgrenze (§ 3 Abs 2 Schlussteil FeZG):** Der Schlussteil steht nach der Aufzählung und spricht von ‚dieser
  Personen‘; er gilt also für alle Gruppen Z 1 bis 9. Für Heime (Abs 3) nennt der Text keine Einkommensgrenze.
* **Richtsatz (§ 3 Abs 2 Schlussteil FeZG):** Die Eingabe `richtsatzCent` ist der Richtsatz für die Haushaltsgröße des
  Antragstellers (Ein- oder Mehrpersonenhaushalt). Der VwGH verlangt bei Mehrpersonenhaushalten den nach der Familiensituation
  kumulierten Richtsatz (VwGH 2. 9. 2026, Ra 2024/15/0054, ECLI:AT:VWGH:2026:RA2024150054.L02; Rechtssatz, der zu § 3 Abs 2
  FeZG ergeht). Das Modell nimmt diese Summe als Eingabe und rechnet sie nicht selbst aus.
* **Einkommen (§ 3 Abs 2 Schlussteil FeZG):** Die Eingabe `einkommenCent` ist das Haushalts-Nettoeinkommen nach § 2 Abs 2 und 3
  (Abzüge schon abgezogen). Die Abzüge des § 2 Abs 3 FeZG berechnet das Modell nicht (siehe ‚Nicht modelliert‘).
* **Doppelbezug (§ 3 Abs 1 Z 1 FeZG):** `doppelbezug` ist wahr, wenn der Antragsteller schon für einen Zugang (gleich wo)
  einen Zuschuss bezieht oder wenn im Haushalt schon einer bezogen wird („pro Haushalt nur eine Zuschussleistung“).
* **Ergebnis ‚kein‘:** Der Wortlaut schließt den Anspruch aus. Das ist nicht ‚nicht geregelt‘: Das Gesetz
  nennt die Voraussetzung ausdrücklich als notwendige Bedingung.

## Modell

Die Tatsachen (`doppelbezug`, `volljaehrig`, `nachFassung2024`, `bezieht`, `gehoerlosOderSchwerHoerbehindert`,
`istLehrling`, die Beträge) sind Pflichtfelder, ohne Voreinstellung. Wertungen haben keine Voreinstellung.
Feststehende Ausschlüsse gehen vor offenen Wertungen: Steht aus den Tatsachen fest, dass ein Anspruch ausscheidet,
ist das Ergebnis `kein`, auch wenn eine Wertung `offen` ist.

## Geltungsbeginn

Die modellierte Fassung gilt für Sachverhalte ab 1. Jänner 2024 (§ 16 Abs 8, Fassung BGBl. I Nr. 112/2023). Für frühere
Sachverhalte gibt die Funktion `anspruch` kein Ergebnis, sondern `nichtGeregelt`; die Tatsache `nachFassung2024` ist dieser
Stichtag. Geprüft: § 16 Abs 1 bis 8 (Inkrafttreten 1. 1. 2001 und die Einzelfassungen), § 13 (Übergang).

## Befunde

* Der Bezug einer Leistung allein genügt nicht: Übersteigt das Haushalts-Nettoeinkommen den Richtsatz um mehr als 12 %,
  hat keine natürliche Person einen Anspruch (`ueber_grenze_kein_anspruch`). Heime (Abs 3) haben keine Einkommensgrenze.
* Ein Doppelbezug schließt den Anspruch auch dann aus, wenn alle Wertungen offen sind (`doppelbezug_schliesst_aus`).

## Nicht modelliert

* **§ 1 und § 2 Abs 1:** Anwendungsbereich und Begriff der Fernsprechentgelte; die Umsatzsteuer-Regel nicht.
* **§ 2 Abs 2 und 3:** Berechnung des Haushalts-Nettoeinkommens und die abzugsfähigen Ausgaben (Hauptmietzins,
  Pauschale ohne Mietverhältnis, außergewöhnliche Belastungen). Eingabe ist das Ergebnis. Der VwGH verlangt für die
  außergewöhnlichen Belastungen deren Anerkennung durch die Finanzbehörden (VwGH 28. 1. 2004, 2002/03/0292,
  ECLI:AT:VWGH:2004:2002030292.X02) und sieht die Abzüge als taxativ an (X01); beides ist nicht umgesetzt.
* **§ 3 Abs 2 Z 1 bis 7:** Die einzelnen Leistungen sind nur als Tatsache ‚bezieht‘ geführt.
* **§ 3 Abs 2 Z 8 (Nachweis):** Die ärztliche Bescheinigung (§ 4 Abs 2) ist nicht modelliert.
* **§ 4 (Verfahren, Antrag, Transparenzdatenbank), § 6 (Verordnung; Beträge in `FeZGV.Hoehe`), § 7 (Auskunft,
  Meldung), § 8 (Erlöschen), § 9 (Bescheid, Entziehung, Rückforderung, Ratenzahlung), § 10 Abs 1 (Gutschrift),
  § 11 (Verträge mit Betreibern), § 12 (Information), § 14 und § 15 (Verweisungen, Vollziehung)**: keine Rechnung.
* **§ 13 (Übergangsbestimmung):** Befreiungen von 2001 galten längstens bis ein Jahr nach Inkrafttreten; für heutige
  Fälle ohne Wirkung.
* **§ 16:** Inkrafttreten nur als Modellgrenze (`nachFassung2024`); die Fassungen 2002, 2014, 2016, 2019, 2021 sind nicht
  nachgerechnet.
* **Frühere Fassung (vor 1. 1. 2024):** kein Ergebnis (`nichtGeregelt`), auch nicht die Einkommensgrenze der
  Gehörlosen von 2010 bis 2023.

## Rechtsprechung

* VwGH 2. 9. 2026, Ra 2024/15/0054, ECLI:AT:VWGH:2026:RA2024150054.L01 bis L03 (§ 3 Abs 2 FeZG; Richtsatz kumuliert bei
  Mehrpersonenhaushalt, L02; Zweck der Einkommensprüfung, L01; Haushaltsrichtsatz nach § 293 ASVG; L03 überträgt dazu die Rechtsprechung zu § 11 Abs 5 NAG).
* VwGH 28. 1. 2004, 2002/03/0292, ECLI:AT:VWGH:2004:2002030292.X01 bis X03 (§ 2 Abs 2 und 3 FeZG; nicht modelliert).
* Abfrage `judikatur "FernsprechentgeltzuschussG 2001"`: Vwgh 10 Treffer, Lvwg, Vfgh, Justiz je 0.
-/

-- Modultabelle: § 3 Abs 1 und 2, § 5, § 10 Abs 2, § 13 FeZG, Verwaltungsgerichtshof 2. 9. 2026 (Richtsatz) | `doppelbezug_schliesst_aus`, `ueber_grenze_kein_anspruch`, `befristung_hoechstens_fuenf_jahre`

namespace AustrianLawLean.FeZG

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Zuschussausgang der Prüfung. `kein` heißt ‚der Wortlaut schließt den Anspruch aus‘, `nichtGeregelt` heißt
‚dieser Sachverhalt fällt nicht in die modellierte Fassung‘. -/
inductive Zuschussausgang where
  /-- Die Voraussetzungen des § 3 Abs 1 und 2 sind nach dem Wortlaut erfüllt. Der Zuschuss ist nach Antrag und Bescheid zu gewähren (§ 4, § 9 Abs 1). -/
  | anspruch
  /-- Eine Wertung, die über den Anspruch entscheidet, ist offen. -/
  | offen
  /-- Der Wortlaut schließt den Anspruch aus: eine Voraussetzung fehlt. -/
  | kein
  /-- Der Sachverhalt fällt vor den 1. 1. 2024 (nicht modelliert). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Die Tatsachen und Wertungen, die § 3 FeZG verlangt. -/
structure Lage where
  /-- § 3 Abs 1 Z 1 (Doppelbezugsverbot): Tatsache, dass der Antragsteller schon für einen Zugang (gleich wo) oder jemand im
  Haushalt schon einen Zuschuss bezieht. -/
  doppelbezug : Bool
  /-- § 3 Abs 1 Z 4: Tatsache, dass der Antragsteller volljährig ist (für natürliche Personen). -/
  volljaehrig : Bool
  /-- § 3 Abs 1 Z 2: Der Antragsteller ist nicht vorgeschoben (Wertung, Lesart siehe oben). -/
  nichtVorgeschoben : Wertung
  /-- § 3 Abs 1 Z 3: Der Zugang wird nicht für geschäftliche Zwecke genutzt (Wertung, Lesart siehe oben). -/
  nichtGeschaeftlich : Wertung
  /-- Tatsache, dass der Sachverhalt nach dem 31. 12. 2023 liegt (Fassung BGBl. I Nr. 112/2023, § 16 Abs 8). -/
  nachFassung2024 : Bool
  /-- § 3 Abs 2 Schlussteil: Haushalts-Nettoeinkommen in Cent nach § 2 Abs 2 und 3 (für Heime ohne Bedeutung). -/
  einkommenCent : Nat
  /-- § 3 Abs 2 Schlussteil: Richtsatz in Cent für die Haushaltsgröße (für Heime ohne Bedeutung). -/
  richtsatzCent : Nat

/-- Die Gruppen des § 3 Abs 2 und Abs 3 FeZG. -/
inductive Grund where
  /-- § 3 Abs 2 Z 1 bis 7: Bezug einer der dort genannten Leistungen (Tatsache). -/
  | leistungsbezug (bezieht : Bool)
  /-- § 3 Abs 2 Z 8: gehörlose oder schwer hörbehinderte Person (Tatsache), sofern der Zugang technisch nutzbar ist (Wertung). -/
  | gehoerlos (gehoerlosOderSchwerHoerbehindert : Bool) (technischNutzbar : Wertung)
  /-- § 3 Abs 2 Z 9: Lehrling gemäß § 1 BAG (Tatsache). -/
  | lehrling (istLehrling : Bool)
  /-- § 3 Abs 3: Heim für gehörlose und schwer hörbehinderte Personen; Zugänglichkeit und technische Ausgestaltung
  (je eine Wertung). -/
  | heim (zugaenglich technisch : Wertung)

/-- § 3 Abs 2 Schlussteil: ‚nicht mehr als 12 %‘ als `100 · einkommen ≤ 112 · richtsatz`. -/
def einkommenInGrenze (einkommenCent richtsatzCent : Nat) : Bool := decide (100 * einkommenCent ≤ 112 * richtsatzCent)

/-- Gehört die Person bzw. das Heim zur Gruppe? (Ohne Einkommensgrenze, siehe `pruefeAbs2`.) -/
def Grund.erfuellt : Grund → Wertung
  | .leistungsbezug b => Wertung.ofBool b
  | .gehoerlos g t => Wertung.und (Wertung.ofBool g) t
  | .lehrling l => Wertung.ofBool l
  | .heim z t => Wertung.und z t

/-- § 3 Abs 1 Z 1 bis 4 für natürliche Personen. Ein feststehender Ausschluss (Doppelbezug, Minderjährigkeit) ergibt
`nein`, auch wenn eine Wertung offen ist. -/
def pruefeAbs1 (l : Lage) : Wertung :=
  if l.doppelbezug || !l.volljaehrig then Wertung.nein
  else Wertung.und l.nichtVorgeschoben l.nichtGeschaeftlich

/-- § 3 Abs 1 Z 1 bis 3 für ein Heim (Lesart: Z 4 entfällt, siehe oben). -/
def pruefeAbsHeim (l : Lage) : Wertung :=
  if l.doppelbezug then Wertung.nein
  else Wertung.und l.nichtVorgeschoben l.nichtGeschaeftlich

/-- § 3 Abs 1 und der Schlussteil des Abs 2 für natürliche Personen: Ein zu hohes Einkommen ist ein feststehender
Ausschluss und geht offenen Wertungen vor. -/
def pruefeAbs2 (l : Lage) : Wertung :=
  if einkommenInGrenze l.einkommenCent l.richtsatzCent then pruefeAbs1 l else Wertung.nein

/-- Die allgemeinen Voraussetzungen für die jeweilige Gruppe. -/
def pruefeFuer (l : Lage) : Grund → Wertung
  | .heim _ _ => pruefeAbsHeim l
  | _ => pruefeAbs2 l

/-- Der Anspruch als Wertung: die allgemeinen Voraussetzungen und die Gruppe müssen beide erfüllt sein (`und`). -/
def anspruchWertung (l : Lage) (g : Grund) : Wertung :=
  Wertung.und (pruefeFuer l g) g.erfuellt

/-- Der Zuschussausgang für einen Antragsteller und eine Gruppe. Vor dem 1. 1. 2024 (`nachFassung2024 = false`) gibt es
kein Ergebnis (nicht modelliert). -/
def anspruch (l : Lage) (g : Grund) : Zuschussausgang :=
  if !l.nachFassung2024 then .nichtGeregelt
  else match anspruchWertung l g with
    | Wertung.ja => .anspruch
    | Wertung.offen => .offen
    | Wertung.nein => .kein

/-! ## Befristung (§ 5 FeZG) und Erstattungsdeckel (§ 10 Abs 2 FeZG) -/

/-- § 5: höchstens fünf Jahre, also höchstens 60 Monate. -/
def befristungZulaessig (monate : Nat) : Bool := decide (monate ≤ 60)

/-- § 10 Abs 2: jährlich bis zu 54 504 625 Euro (ganze Euro). -/
def erstattungsdeckelEuro : Nat := 54504625

/-- Der Erstattungsdeckel in Cent. -/
def erstattungsdeckelCent : Nat := 100 * erstattungsdeckelEuro

/-! ## Sätze -/

/-- Feststehender Ausschluss schlägt offene Wertungen: ein Doppelbezug ist ‚kein‘, auch wenn alles andere offen ist. -/
theorem doppelbezug_schliesst_aus (l : Lage) (g : Grund) (h : l.doppelbezug = true)
    (hf : l.nachFassung2024 = true) :
    anspruch l g = .kein := by
  cases g <;> simp [anspruch, anspruchWertung, pruefeFuer, pruefeAbs2, pruefeAbs1, pruefeAbsHeim, h, hf, Wertung.und]

/-- Vor dem 1. 1. 2024 gibt das Modell kein Ergebnis aus. -/
theorem vor_fassung_nicht_geregelt (l : Lage) (g : Grund) (h : l.nachFassung2024 = false) :
    anspruch l g = .nichtGeregelt := by
  simp [anspruch, h]

/-- Eine offene Wertung `nichtVorgeschoben` bleibt offen, wenn sonst alles erfüllt ist (Bezug nach Z 1 bis 7).
Ausgewiesen: entfaltet nur die Definition. -/
theorem offene_wertung_bleibt_offen (l : Lage)
    (h1 : l.doppelbezug = false) (h2 : l.volljaehrig = true) (h3 : l.nichtVorgeschoben = Wertung.offen)
    (h6 : l.nichtGeschaeftlich = Wertung.ja)
    (h4 : l.nachFassung2024 = true) (he : einkommenInGrenze l.einkommenCent l.richtsatzCent = true) :
    anspruch l (.leistungsbezug true) = .offen := by
  simp [anspruch, anspruchWertung, pruefeFuer, pruefeAbs2, pruefeAbs1, Grund.erfuellt, h1, h2, h3, h4, h6, he,
    Wertung.und, Wertung.ofBool]

/-- § 3 Abs 2 Schlussteil: Über der Grenze hat keine Gruppe außer dem Heim (Abs 3) einen Anspruch. -/
theorem ueber_grenze_kein_anspruch (l : Lage) (g : Grund) (hg : ∀ z t, g ≠ .heim z t)
    (h : 112 * l.richtsatzCent < 100 * l.einkommenCent) (hf : l.nachFassung2024 = true) :
    anspruch l g = .kein := by
  have he : einkommenInGrenze l.einkommenCent l.richtsatzCent = false := by
    simp [einkommenInGrenze]; omega
  cases g with
  | heim z t => exact absurd rfl (hg z t)
  | leistungsbezug b => simp [anspruch, anspruchWertung, pruefeFuer, pruefeAbs2, he, hf, Wertung.und]
  | gehoerlos b t => simp [anspruch, anspruchWertung, pruefeFuer, pruefeAbs2, he, hf, Wertung.und]
  | lehrling b => simp [anspruch, anspruchWertung, pruefeFuer, pruefeAbs2, he, hf, Wertung.und]

/-- Beispiel: Die Grenze liegt bei genau 112 % des Richtsatzes; ein Cent mehr ist zu viel. -/
example : einkommenInGrenze 112000 100000 = true ∧ einkommenInGrenze 112001 100000 = false := by
  decide

/-- Beispiel: Ein Anspruch nach § 3 Abs 2 Z 1 (Bezug) bei vollständig erfüllten Voraussetzungen. -/
example : anspruch
    { doppelbezug := false, volljaehrig := true, nichtVorgeschoben := Wertung.ja,
      nichtGeschaeftlich := Wertung.ja, nachFassung2024 := true,
      einkommenCent := 100000, richtsatzCent := 100000 }
    (.leistungsbezug true) = .anspruch := by
  decide

/-- Beispiel: Ohne Volljährigkeit (§ 3 Abs 1 Z 4) gibt es keinen Anspruch, auch wenn die Wertungen offen sind. -/
example : anspruch
    { doppelbezug := false, volljaehrig := false, nichtVorgeschoben := Wertung.offen,
      nichtGeschaeftlich := Wertung.offen, nachFassung2024 := true,
      einkommenCent := 100000, richtsatzCent := 100000 }
    (.leistungsbezug true) = .kein := by
  decide

/-- Beispiel: Ohne Bezug nach Z 1 bis 7 gibt es keinen Anspruch aus § 3 Abs 2. -/
example : anspruch
    { doppelbezug := false, volljaehrig := true, nichtVorgeschoben := Wertung.ja,
      nichtGeschaeftlich := Wertung.ja, nachFassung2024 := true,
      einkommenCent := 100000, richtsatzCent := 100000 }
    (.leistungsbezug false) = .kein := by
  decide

/-- Beispiel: Ein Bezieher einer Pension (Z 1), eine gehörlose Person (Z 8) und ein Lehrling (Z 9) über der Grenze haben
keinen Anspruch. -/
example : ∀ g ∈ [Grund.leistungsbezug true, .gehoerlos true Wertung.ja, .lehrling true],
    anspruch
      { doppelbezug := false, volljaehrig := true, nichtVorgeschoben := Wertung.ja,
        nichtGeschaeftlich := Wertung.ja, nachFassung2024 := true,
        einkommenCent := 112001, richtsatzCent := 100000 } g = .kein := by
  decide

/-- Beispiel: Ein Lehrling genau an der Grenze bekommt den Zuschuss, sofern Abs 1 erfüllt ist. -/
example : anspruch
    { doppelbezug := false, volljaehrig := true, nichtVorgeschoben := Wertung.ja,
      nichtGeschaeftlich := Wertung.ja, nachFassung2024 := true,
      einkommenCent := 112000, richtsatzCent := 100000 }
    (.lehrling true) = .anspruch := by
  decide

/-- Beispiel: Ein Heim mit nutzbarem Zugang bekommt den Zuschuss, auch wenn Z 4 (Volljährigkeit) nicht passt
(Lesart: Z 4 entfällt für Heime). Eine Einkommensgrenze gibt es für Heime nicht. -/
example : anspruch
    { doppelbezug := false, volljaehrig := false, nichtVorgeschoben := Wertung.ja,
      nichtGeschaeftlich := Wertung.ja, nachFassung2024 := true,
      einkommenCent := 999999, richtsatzCent := 0 }
    (.heim Wertung.ja Wertung.ja) = .anspruch := by
  decide

/-- Beispiel: Die Lesart ‚nicht glaubhaft gemacht‘ (`nein`) schließt den Anspruch aus. -/
example : anspruch
    { doppelbezug := false, volljaehrig := true, nichtVorgeschoben := Wertung.nein,
      nichtGeschaeftlich := Wertung.offen, nachFassung2024 := true,
      einkommenCent := 100000, richtsatzCent := 100000 }
    (.leistungsbezug true) = .kein := by
  decide

/-- Beispiel: Eine gehörlose Person mit offen gebliebener technischer Nutzbarkeit (§ 3 Abs 2 Z 8) ist offen, nicht ‚ja‘;
ohne Gehörlosigkeit (`false`) gibt es keinen Anspruch aus Z 8. -/
example : anspruch
    { doppelbezug := false, volljaehrig := true, nichtVorgeschoben := Wertung.ja,
      nichtGeschaeftlich := Wertung.ja, nachFassung2024 := true,
      einkommenCent := 100000, richtsatzCent := 100000 }
    (.gehoerlos true Wertung.offen) = .offen ∧
    anspruch
    { doppelbezug := false, volljaehrig := true, nichtVorgeschoben := Wertung.ja,
      nichtGeschaeftlich := Wertung.ja, nachFassung2024 := true,
      einkommenCent := 100000, richtsatzCent := 100000 }
    (.gehoerlos false Wertung.ja) = .kein := by
  decide

/-- § 5: die Befristung darf höchstens fünf Jahre betragen (60 Monate); beide Seiten der Grenze. -/
theorem befristung_hoechstens_fuenf_jahre :
    befristungZulaessig 60 = true ∧ befristungZulaessig 61 = false := by
  decide

/-- § 10 Abs 2: Der Deckel in Cent ist hundertmal der Betrag in ganzen Euro. -/
example : erstattungsdeckelCent = 5450462500 := by
  decide

end AustrianLawLean.FeZG
