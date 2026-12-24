import AustrianLawLean.TNG.Ruecktritt

/-!
# TNG 2011: Rücktrittsfrist, solange der Verbraucher das Vertragsdokument nicht erhalten hat (§ 8 Abs 2, Issue #833)

Quelle: RIS, Teilzeitnutzungsgesetz 2011 (TNG 2011), BGBl. I Nr. 8/2011, Gesetzesnummer 20007145, §§ 8 und 9
(NOR40126621, NOR40126622), § 6 Abs 5 (NOR40182075) und § 19 (NOR40182076); Wortlaut in `TNG/Ruecktritt.lean` und
`TNG/Begriffe.lean`, Fassung vom 11. Dezember 2026, CC BY 4.0.

**§ 8 Abs 2 TNG 2011** (NOR40126621): „Die Frist zum Rücktritt beginnt 1. mit dem Tag des Abschlusses des Vertrags oder
des verbindlichen Vorvertrags oder 2. mit dem Tag, an dem der Verbraucher das Dokument über den Vertrag oder den
verbindlichen Vorvertrag erhält, sofern dieser nach dem in Z 1 genannten Zeitpunkt liegt.“

## Materialien und Richtlinie

**ErläutRV 1028 BlgNR XXIV. GP** (parlament.gv.at, gelesen am 24. Dezember 2026), Auslegungsbehelf, keine Rechtsprechung:

* Zu § 8: Die Fristenregelung des § 8 Abs 2 ‚knüpft an den gleichsam störungsfreien, idealtypischen Regelfall des
  Vertragsabschlusses an‘; ‚Nur in diesem idealtypischen Fall beginnt die Rücktrittsfrist mit Vertragsabschluss bzw. mit
  der erst später erfolgten Übergabe des Vertragsdokuments.‘ Bei einem ‚Störfall‘ richtet sich der Lauf nach § 9.
* Zu § 9: Bei einem Mangel der Informationen oder des Formblatts besteht die Rechtsfolge darin, ‚dass die
  Rücktrittsfrist nicht zu laufen beginnt‘; die Obergrenzen zählen ‚jeweils ab dem gemäß § 8 Abs. 2 maßgeblichen
  Zeitpunkt für den Beginn des Fristenlaufs‘.

**Richtlinie 2008/122/EG, Art 6** (CELEX 32008L0122, über CELLAR gelesen am 24. Dezember 2026), die §§ 8 und 9 nach den
Erläuterungen umsetzen. Abs 2: Die Widerrufsfrist wird berechnet ‚ab dem Tag des Abschlusses des Vertrags oder
verbindlichen Vorvertrags oder‘ ‚ab dem Tag, an dem der Verbraucher den Vertrag oder verbindlichen Vorvertrag erhält,
sofern dieser nach dem unter Buchstabe a genannten Zeitpunkt liegt‘.

## Was daraus folgt und was offen bleibt

Fehlt neben dem Vertragsdokument auch das ausgefüllte Rücktrittsformblatt (nach § 6 Abs 5 Teil des Dokuments), läuft nach
§ 9 Abs 2 keine vierzehntägige Frist. Weder Wortlaut noch Materialien noch Richtlinie sagen ausdrücklich, ab welchem Tag
die Obergrenze zählt, solange das Dokument fehlt. Das Modell führt zwei **Lesarten** (`DokumentLesart`):

* `abschluss`: Solange kein Dokument da ist, ist der Zeitpunkt nach § 8 Abs 2 der Abschluss (Z 1; Z 2 setzt einen Erhalt
  voraus). Die Obergrenzen des § 9 laufen ab dem Abschluss.
* `wartetAufDokument`: Der Zeitpunkt nach § 8 Abs 2 steht erst mit dem Erhalt fest; vorher läuft weder die Frist noch
  eine Obergrenze.

`standOhneDokument` antwortet nur dann `laeuft`, wenn beide Lesarten so antworten, sonst `offen`, nie `abgelaufen`.
In beiden Lesarten gilt: Wird das Dokument später ausgehändigt, ist nach § 8 Abs 2 Z 2 der Tag des Erhalts maßgeblich,
und die Frist endet frühestens 14 Tage danach (`spaetere_aushaendigung_oeffnet`, Anwendung des Wortlauts). Ein in der
Lesart `abschluss` schon erreichtes Ende ist daher nur endgültig, wenn das Dokument nie kommt. Die Gegenlesart, dass das
nach § 9 erloschene Recht nicht wieder auflebt („kann das Rücktrittsrecht jedoch nicht mehr ausgeübt werden“), ist nicht
modelliert; sie ist eine offene Frage.

## Rechtsprechung

Keine Entscheidung gefunden: Die Abfragen zu §§ 8 bis 12 TNG 2011 beim OGH ergaben keinen Treffer (11. Dezember 2026,
siehe `TNG/Ruecktritt.lean`). Unionsgerichtliche Entscheidungen zu Art 6 der Richtlinie 2008/122/EG wurden nicht gesucht.

## Geltungsbeginn

§ 19 TNG 2011: Das Gesetz gilt für Verträge ab dem 23. Februar 2011 (`TNG.Begriffe.fassung`); für frühere Verträge gibt
`standOhneDokument` `none` aus.

## Befunde

* **Vierzehn Tage sind sicher (`ohneDokument_laeuft_bis_14`):** Bis zum 14. Tag nach dem Abschluss läuft die Frist in
  beiden Lesarten.
* **Danach nie ein festes „abgelaufen“ (`ohneDokument_nie_abgelaufen`, `ohneDokument_beispiel`):** Ohne Dokument gibt das
  Modell nach dem Ende der Lesart `abschluss` `offen`, weil die Lesart `wartetAufDokument` keine Obergrenze kennt.
* **Lesart `abschluss` begrenzt auf 380 Tage (`abschluss_hoechstens_380`)**, gerechnet vor jeder Verschiebung über freie
  Tage.

## Nicht modelliert

* Ob eine Aushändigung nach Ablauf einer Obergrenze das Rücktrittsrecht wieder eröffnet (siehe oben).
* Ein Rückgriff auf § 3 Abs 1 KSchG oder auf die Nichtigkeit wegen Formmangels nach § 6 Abs 1 TNG 2011.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 8 Abs 2 TNG 2011 ohne Vertragsdokument, ErläutRV 1028 BlgNR XXIV. GP, Art 6 RL 2008/122/EG (Issue #833) | `ohneDokument_laeuft_bis_14`, `ohneDokument_nie_abgelaufen`, `abschluss_hoechstens_380`, `spaetere_aushaendigung_oeffnet`

namespace AustrianLawLean.TNG.OhneDokument

open AustrianLawLean.Grundlagen
open AustrianLawLean.TNG.Begriffe
open AustrianLawLean.TNG.Ruecktritt

/-- Eine Lage, in der der Verbraucher das Vertragsdokument (noch) nicht erhalten hat. -/
structure Lage833 where
  /-- § 8 Abs 2 Z 1: Tag des Abschlusses des Vertrags oder verbindlichen Vorvertrags. -/
  abschluss : Datum
  /-- § 9 Abs 1: Tag des vollständigen Erhalts der Informationen (`none`: nie). -/
  informationen : Option Datum
  /-- § 9 Abs 2: Tag des Erhalts des ausgefüllten Rücktrittsformulars (`none`: nie). -/
  ruecktrittsformular : Option Datum
  deriving DecidableEq, Repr

/-- Ab welchem Tag die Obergrenzen des § 9 zählen, solange das Dokument fehlt (offene Lesart, siehe Kopf). -/
inductive DokumentLesart where
  /-- Ab dem Abschluss (§ 8 Abs 2 Z 1). -/
  | abschluss
  /-- Erst ab dem Erhalt des Dokuments; vorher läuft keine Obergrenze. -/
  | wartetAufDokument
  deriving DecidableEq, Repr

/-- Lesart `abschluss` als Fristlage: Der Zeitpunkt nach § 8 Abs 2 ist der Abschluss. -/
def Lage833.fristlage (l : Lage833) : Fristlage :=
  { abschluss := l.abschluss, dokument := l.abschluss, informationen := l.informationen,
    ruecktrittsformular := l.ruecktrittsformular }

/-- Stand der Rücktrittsfrist am Tag `tag` nach einer Lesart. -/
def standNach (a : DokumentLesart) (l : Lage833) (tag : Nat) : Stand :=
  match a with
  | .abschluss => stand l.fristlage.lage tag
  | .wartetAufDokument => .laeuft

/-- § 8 Abs 2, § 9 TNG 2011: Stand der Rücktrittsfrist am Tag `tag`, wenn bis dahin kein Vertragsdokument ausgehändigt
    wurde. `none` für Verträge, die nicht unter das TNG 2011 fallen (§ 19). `laeuft` nur, wenn beide Lesarten so
    antworten, sonst `offen`. -/
def standOhneDokument (art : Vertragsart) (l : Lage833) (tag : Nat) : Option Stand :=
  if fassung art l.abschluss = some .tng2011 then
    some (if standNach .abschluss l tag = .laeuft then .laeuft else .offen)
  else none

/-- `laeuft` steht genau dann fest, wenn beide Lesarten so antworten (für Verträge unter dem TNG 2011). -/
theorem ohneDokument_laeuft_gdw (art : Vertragsart) (l : Lage833) (tag : Nat)
    (h : fassung art l.abschluss = some .tng2011) :
    standOhneDokument art l tag = some .laeuft ↔ ∀ a, standNach a l tag = .laeuft := by
  unfold standOhneDokument
  simp only [h, ite_true]
  constructor
  · intro hs a
    cases a
    · by_cases hc : standNach .abschluss l tag = .laeuft
      · exact hc
      · simp [hc] at hs
    · rfl
  · intro ha
    simp [ha .abschluss]

/-- Ohne Vertragsdokument gibt das Modell nie ein festes „abgelaufen“ aus. -/
theorem ohneDokument_nie_abgelaufen (art : Vertragsart) (l : Lage833) (tag : Nat) :
    standOhneDokument art l tag ≠ some .abgelaufen := by
  unfold standOhneDokument
  split
  · split <;> simp
  · simp

/-- In der Lesart `abschluss` ist der Zeitpunkt nach § 8 Abs 2 der Abschluss. -/
theorem fristlage_beginn (l : Lage833) : l.fristlage.beginnDatum = l.abschluss := by
  simp [Lage833.fristlage, Fristlage.beginnDatum]

/-- **Befund:** Bis zum 14. Tag nach dem Abschluss läuft die Frist in beiden Lesarten, gleich welche Unterlagen fehlen.
    Für jeden Vertrag unter dem TNG 2011 mit gültigem Abschlussdatum ab 2000. -/
theorem ohneDokument_laeuft_bis_14 (art : Vertragsart) (l : Lage833) (tag : Nat)
    (h : fassung art l.abschluss = some .tng2011) (hd : l.abschluss.gueltig = true) (h2000 : 2000 ≤ l.abschluss.jahr)
    (ht : tag ≤ l.abschluss.toTag + 14) :
    standOhneDokument art l tag = some .laeuft := by
  have hg := Fristlage.frist_grenzen l.fristlage (by rw [fristlage_beginn]; exact hd)
    (by rw [fristlage_beginn]; exact h2000)
  have hb : l.fristlage.lage.beginn = l.abschluss.toTag := by
    simp [Fristlage.lage, fristlage_beginn]
  have hja : ∀ e, tag ≤ e → (verschobenesEnde .offen e).rechtzeitig tag = .ja := by
    intro e he
    have h1 := Fristende.verschiebe_nie_frueher Fristende.Regel.zivilrecht (Fristende.argKalender .offen) false e
    have h2 := Fristende.verschiebe_false_le_true Fristende.Regel.zivilrecht (Fristende.argKalender .offen) e
    unfold verschobenesEnde
    rw [Fristende.ende_offen _ _ _ rfl]
    unfold Fristende.Ende.aus
    split
    · simp only [Fristende.Ende.rechtzeitig]
      rw [decide_eq_true (Nat.le_trans he h1)]
      rfl
    · simp only [Fristende.Ende.rechtzeitig]
      simp [Nat.le_trans he h1]
  have hl : stand l.fristlage.lage tag = .laeuft := by
    have hk : tag ≤ endeKumulativ l.fristlage.lage := by omega
    have hkg : endeKumulativ l.fristlage.lage ≤ endeGetrennt l.fristlage.lage := hg.2.1
    unfold stand standMit fristende
    generalize endeKumulativ l.fristlage.lage = k at hk hkg ⊢
    generalize endeGetrennt l.fristlage.lage = g at hkg ⊢
    by_cases hkgl : k = g
    · simp only [hkgl, ite_true]
      simp only [hja g (by omega)]
    · simp only [hkgl, ite_false]
      have h3 : tag ≤ min k g := by omega
      have h4 := Fristende.verschiebe_nie_frueher Fristende.Regel.zivilrecht (Fristende.argKalender .offen) false (min k g)
      have h5 : tag ≤ (verschobenesEnde .offen (min k g)).frueh := by
        unfold verschobenesEnde
        rw [Fristende.ende_offen _ _ _ rfl, Fristende.aus_frueh]
        exact Nat.le_trans h3 h4
      simp [h5]
  simp [standOhneDokument, h, standNach, hl]

/-- **Befund (Lesart `abschluss`):** Die Frist endet in beiden Lesarten des § 9 spätestens 380 Tage nach dem Abschluss,
    vor jeder Verschiebung über freie Tage. -/
theorem abschluss_hoechstens_380 (l : Lage833) (hd : l.abschluss.gueltig = true) (h2000 : 2000 ≤ l.abschluss.jahr) :
    endeKumulativ l.fristlage.lage ≤ l.abschluss.toTag + 380 ∧ endeGetrennt l.fristlage.lage ≤ l.abschluss.toTag + 380 := by
  have hg := Fristlage.frist_grenzen l.fristlage (by rw [fristlage_beginn]; exact hd)
    (by rw [fristlage_beginn]; exact h2000)
  have hb : l.fristlage.lage.beginn = l.abschluss.toTag := by
    simp [Fristlage.lage, fristlage_beginn]
  omega

/-- **Anwendung (§ 8 Abs 2 Z 2):** Wird das Dokument an einem späteren Tag `d` ausgehändigt, endet die Frist in beiden
    Lesarten des § 9 frühestens 14 Tage nach `d`, gleich wie viel Zeit seit dem Abschluss vergangen ist. -/
theorem spaetere_aushaendigung_oeffnet (l : Lage833) (d : Datum) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr)
    (h : l.abschluss.toTag < d.toTag) :
    d.toTag + 14 ≤ endeKumulativ { l.fristlage with dokument := d }.lage ∧
    d.toTag + 14 ≤ endeGetrennt { l.fristlage with dokument := d }.lage := by
  have hbd : ({ l.fristlage with dokument := d } : Fristlage).beginnDatum = d := by
    simp [Lage833.fristlage, Fristlage.beginnDatum, h]
  have hg := Fristlage.frist_grenzen { l.fristlage with dokument := d } (by rw [hbd]; exact hd)
    (by rw [hbd]; exact h2000)
  have hb : ({ l.fristlage with dokument := d } : Fristlage).lage.beginn = d.toTag := by
    simp [Fristlage.lage, hbd]
  omega

/-- Beispiel: Vertrag am 10. Juli 2027, Informationen sofort, weder Vertragsdokument noch Rücktrittsformular. -/
def nieErhalten : Lage833 :=
  { abschluss := ⟨2027, 7, 10⟩, informationen := some ⟨2027, 7, 10⟩, ruecktrittsformular := none }

/-- Beispiel zu `ohneDokument_laeuft_bis_14`, `ohneDokument_nie_abgelaufen` und `ohneDokument_laeuft_gdw`: am 24. Juli
    2027 läuft die Frist; auch im Juli 2028 noch (Lesart `abschluss` bis 24. Juli 2028); am 25. Juli 2028 ist sie offen,
    ebenso 2030; ein Vertrag vom 22. Februar 2011 fällt nicht unter das TNG 2011. -/
theorem ohneDokument_beispiel :
    standOhneDokument .teilzeitnutzung nieErhalten (tag 2027 7 24) = some .laeuft ∧
    standOhneDokument .teilzeitnutzung nieErhalten (tag 2028 7 24) = some .laeuft ∧
    standOhneDokument .teilzeitnutzung nieErhalten (tag 2028 7 25) = some .offen ∧
    standOhneDokument .teilzeitnutzung nieErhalten (tag 2030 1 15) = some .offen ∧
    standOhneDokument .teilzeitnutzung { nieErhalten with abschluss := ⟨2011, 2, 22⟩ } (tag 2011 3 1) = none := by
  decide +kernel

/-- Beispiel zu `abschluss_hoechstens_380`: Der Abschluss am 10. Juli 2027 erreicht die Grenze (das Jahr enthält den
    29. Februar 2028). -/
example : endeGetrennt nieErhalten.fristlage.lage = tag 2027 7 10 + 380 := by decide +kernel

/-- Beispiel zu `spaetere_aushaendigung_oeffnet`: Kommt das Dokument erst am 1. September 2029, mehr als zwei Jahre nach
    dem Abschluss, endet die Frist frühestens am 15. September 2029. -/
example : tag 2029 9 1 + 14 ≤ endeGetrennt { nieErhalten.fristlage with dokument := ⟨2029, 9, 1⟩ }.lage :=
  (spaetere_aushaendigung_oeffnet nieErhalten ⟨2029, 9, 1⟩ (by decide) (by decide) (by decide +kernel)).2

end AustrianLawLean.TNG.OhneDokument
