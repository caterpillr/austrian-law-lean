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
  Zeitpunkt für den Beginn des Fristenlaufs‘. Die Obergrenze ist eine, ‚ab der das Rücktrittsrecht dann trotz
  Vorliegens des jeweiligen Mangels erlischt‘; die Frist wird ‚um maximal drei Monate und bei einem Mangel hinsichtlich
  des Rücktrittsformblatts um maximal ein Jahr verlängert‘. Das spricht für eine Obergrenze ab einem festen Tag, sagt
  aber nicht, welcher Tag das ohne Dokument ist.

**Richtlinie 2008/122/EG** (CELEX 32008L0122, über CELLAR gelesen am 24. Dezember 2026), die §§ 8 und 9 nach den
Erläuterungen umsetzen.

* Art 6 Abs 2: ‚Die Widerrufsfrist wird wie folgt berechnet: a) ab dem Tag des Abschlusses des Vertrags oder verbindlichen
  Vorvertrags oder b) ab dem Tag, an dem der Verbraucher den Vertrag oder verbindlichen Vorvertrag erhält, sofern dieser nach
  dem unter Buchstabe a genannten Zeitpunkt liegt.‘ Nach Abs 3 Buchstabe a endet die Widerrufsfrist ohne ausgefülltes
  Widerrufsformblatt ein Jahr und 14 Kalendertage nach dem in Abs 2 genannten Tag (Inhalt wiedergegeben).
  **Richtung:** Buchstabe b spricht für das Warten auf den Erhalt, weil auch die Höchstfrist an den Tag des Abs 2 anknüpft.
* Anhang V, Formblatt: ‚Hat der Verbraucher dieses Formblatt nicht erhalten, so beginnt die Widerrufsfrist, wenn der
  Verbraucher dieses Formblatt erhalten hat, endet aber in jedem Fall nach einem Jahr und 14 Kalendertagen.‘ **Richtung:**
  ein feststehendes Ende (eher Lesart `abschluss`); ab welchem Tag, sagt der Satz nicht.
* Art 5 Abs 5 und § 6 Abs 6 TNG 2011: Der Verbraucher bekommt die Ausfertigung bei Vertragsschluss („Unmittelbar nach
  Vertragsabschluss muss dem Verbraucher eine Ausfertigung des Vertragsdokuments zur Verfügung gestellt werden.“,
  § 6 Abs 6). Erwägungsgrund 12 verlangt das ebenso, nennt die erweiterte Frist aber nur für fehlende Informationen.
  **Richtung:** Die Pflicht allein entscheidet nicht, ab wann eine Frist läuft.

## Was daraus folgt und was offen bleibt

Fehlt neben dem Vertragsdokument auch das ausgefüllte Rücktrittsformblatt (nach § 6 Abs 5 Teil des Dokuments), läuft nach
§ 9 Abs 2 keine vierzehntägige Frist. Weder Wortlaut noch Materialien noch Richtlinie sagen ausdrücklich, ab welchem Tag
die Obergrenze zählt, solange das Dokument fehlt. Das Modell führt zwei **Lesarten** (`DokumentLesart`):

* `abschluss`: Solange kein Dokument da ist, ist der Zeitpunkt nach § 8 Abs 2 der Abschluss (Z 1; Z 2 setzt einen Erhalt
  voraus). Die Obergrenzen des § 9 laufen ab dem Abschluss.
* `wartetAufDokument`: Der Zeitpunkt nach § 8 Abs 2 steht erst mit dem Erhalt fest; vorher läuft weder die Frist noch
  eine Obergrenze.

**Fehlt nur das Dokument** (Informationen und Formblatt sind da), greift § 9 nicht. Die Lesart `abschluss` lässt dann die
14 Tage ab dem Abschluss ablaufen; § 8 Abs 2 Z 2 stellt aber auf den späteren Erhalt ab. Ob die Frist nach Z 1 schon läuft,
solange das Dokument nicht da ist, ist nicht entschieden. Das Modell gibt nach dem Ablauf `offen`
(`nurDokumentFehlt_grenze`).

`standOhneDokument` antwortet nur dann `laeuft`, wenn beide Lesarten so antworten, sonst `offen`, nie `abgelaufen`.
Wird das Dokument später ausgehändigt, ist nach dem Wortlaut von § 8 Abs 2 Z 2 der Tag des Erhalts maßgeblich. Die
Rechnung des § 9 ab diesem Tag endet frühestens 14 Tage danach (`spaetere_aushaendigung_wortlaut`). **Gegenlesart** bei
fehlenden Informationen oder fehlendem Formblatt: Ein nach § 9 erloschenes Recht lebt nicht wieder auf („kann das
Rücktrittsrecht jedoch nicht mehr ausgeübt werden“). Fehlt nur das Dokument, trägt dieser Satz nicht; dagegen spräche nur,
dass die Frist nach Z 1 schon abgelaufen wäre. Welche Lesart gilt, ist offen; `standOhneDokument` rechnet die spätere
Aushändigung nicht.

In der Lesart `wartetAufDokument` gilt eine Erklärung vor Fristbeginn als rechtzeitig (`laeuft`). Das ist die
unbelegte Lesart zum Absenden vor dem Fristbeginn aus `TNG/Ruecktritt.lean`.

## Tauschsystemvertrag

§ 8 Abs 3: Für einen gleichzeitig angebotenen Tauschsystemvertrag gilt die Frist des Teilzeitnutzungsvertrags
(„für deren Berechnung allein der Teilzeitnutzungsvertrag maßgeblich ist“). Dafür gibt `standOhneDokument` `none` aus;
der Stand ist mit der Lage des Teilzeitnutzungsvertrags zu rechnen.

## Rechtsprechung

Keine Entscheidung gefunden: Die Abfragen zu §§ 8 bis 12 TNG 2011 beim OGH ergaben keinen Treffer (11. Dezember 2026,
siehe `TNG/Ruecktritt.lean`). Unionsgerichtliche Entscheidungen zu Art 6 der Richtlinie 2008/122/EG wurden nicht gesucht.

## Geltungsbeginn

§ 19 TNG 2011: Das Gesetz gilt für Verträge ab dem 23. Februar 2011 (`TNG.Begriffe.fassung`); für frühere Verträge gibt
`standOhneDokument` `none` aus. § 8 gilt in dieser Fassung seit diesem Tag.

## Befunde

* **Vierzehn Tage sind sicher (`ohneDokument_laeuft_bis_14`):** Bis zum 14. Tag nach dem Abschluss läuft die Frist in
  beiden Lesarten.
* **Danach offen (`ohneDokument_beispiel`, `nurDokumentFehlt_grenze`):** Ohne Dokument gibt das Modell nach dem Ende der Lesart `abschluss`
  `offen`, weil die Lesart `wartetAufDokument` keine Obergrenze kennt. Dass nie `abgelaufen` herauskommt
  (`ohneDokument_nie_abgelaufen`), folgt unmittelbar aus der Definition (ausgewiesen), ebenso `ohneDokument_laeuft_gdw`.
* **Lesart `abschluss` begrenzt auf 380 Tage (`abschluss_hoechstens_380`)**, gerechnet vor jeder Verschiebung über freie
  Tage.

## Nicht modelliert

* Ob eine Aushändigung nach Ablauf einer Obergrenze das Rücktrittsrecht wieder eröffnet (siehe oben).
* Die Frist eines gleichzeitig angebotenen Tauschsystemvertrags (§ 8 Abs 3, siehe oben).
* Ein Rückgriff auf § 3 Abs 1 KSchG oder auf die Nichtigkeit wegen Formmangels nach § 6 Abs 1 TNG 2011.
* Ob österreichisches Recht anwendbar ist oder § 17 TNG 2011 greift (vorausgesetzt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 8 Abs 2 TNG 2011 ohne Vertragsdokument, ErläutRV 1028 BlgNR XXIV. GP, Art 6 RL 2008/122/EG (Issue #833) | `ohneDokument_laeuft_bis_14`, `abschluss_hoechstens_380`, `ohneDokument_beispiel`, `nurDokumentFehlt_grenze`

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
  /-- § 8 Abs 3: Der Vertrag ist ein Tauschsystemvertrag, der gleichzeitig mit dem Teilzeitnutzungsvertrag angeboten
      wurde (bei anderen Vertragsarten ohne Wirkung). -/
  gleichzeitigAngeboten : Bool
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
    wurde. `none` für Verträge, die nicht unter das TNG 2011 fallen (§ 19), und für gleichzeitig angebotene
    Tauschsystemverträge (§ 8 Abs 3: maßgeblich ist der Teilzeitnutzungsvertrag). `laeuft` nur, wenn beide Lesarten so
    antworten, sonst `offen`. -/
def standOhneDokument (art : Vertragsart) (l : Lage833) (tag : Nat) : Option Stand :=
  if art = .tauschsystem ∧ l.gleichzeitigAngeboten = true then none
  else if fassung art l.abschluss = some .tng2011 then
    some (if standNach .abschluss l tag = .laeuft then .laeuft else .offen)
  else none

/-- `laeuft` steht genau dann fest, wenn beide Lesarten so antworten (für Verträge unter dem TNG 2011 außerhalb von § 8 Abs 3; ausgewiesen, folgt aus der Definition). -/
theorem ohneDokument_laeuft_gdw (art : Vertragsart) (l : Lage833) (tag : Nat)
    (h : fassung art l.abschluss = some .tng2011) (h3 : ¬ (art = .tauschsystem ∧ l.gleichzeitigAngeboten = true)) :
    standOhneDokument art l tag = some .laeuft ↔ ∀ a, standNach a l tag = .laeuft := by
  unfold standOhneDokument
  simp only [h3, h, ite_true, ite_false]
  constructor
  · intro hs a
    cases a
    · by_cases hc : standNach .abschluss l tag = .laeuft
      · exact hc
      · simp [hc] at hs
    · rfl
  · intro ha
    simp [ha .abschluss]

/-- Ohne Vertragsdokument gibt das Modell nie ein festes „abgelaufen“ aus (ausgewiesen, folgt aus der Definition). -/
theorem ohneDokument_nie_abgelaufen (art : Vertragsart) (l : Lage833) (tag : Nat) :
    standOhneDokument art l tag ≠ some .abgelaufen := by
  unfold standOhneDokument
  split
  · simp
  · split
    · split <;> simp
    · simp

/-- In der Lesart `abschluss` ist der Zeitpunkt nach § 8 Abs 2 der Abschluss. -/
theorem fristlage_beginn (l : Lage833) : l.fristlage.beginnDatum = l.abschluss := by
  simp [Lage833.fristlage, Fristlage.beginnDatum]

/-- **Befund:** Bis zum 14. Tag nach dem Abschluss läuft die Frist in beiden Lesarten, gleich welche Unterlagen fehlen.
    Für jeden Vertrag unter dem TNG 2011 mit gültigem Abschlussdatum ab 2000, außer gleichzeitig angebotenen
    Tauschsystemverträgen (§ 8 Abs 3). -/
theorem ohneDokument_laeuft_bis_14 (art : Vertragsart) (l : Lage833) (tag : Nat)
    (h : fassung art l.abschluss = some .tng2011) (h3 : ¬ (art = .tauschsystem ∧ l.gleichzeitigAngeboten = true))
    (hd : l.abschluss.gueltig = true) (h2000 : 2000 ≤ l.abschluss.jahr)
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
  simp only [standOhneDokument, h3, h, standNach, hl, ite_true, ite_false]

/-- **Befund (Lesart `abschluss`):** Die Frist endet in beiden Lesarten des § 9 spätestens 380 Tage nach dem Abschluss,
    vor jeder Verschiebung über freie Tage. -/
theorem abschluss_hoechstens_380 (l : Lage833) (hd : l.abschluss.gueltig = true) (h2000 : 2000 ≤ l.abschluss.jahr) :
    endeKumulativ l.fristlage.lage ≤ l.abschluss.toTag + 380 ∧ endeGetrennt l.fristlage.lage ≤ l.abschluss.toTag + 380 := by
  have hg := Fristlage.frist_grenzen l.fristlage (by rw [fristlage_beginn]; exact hd)
    (by rw [fristlage_beginn]; exact h2000)
  have hb : l.fristlage.lage.beginn = l.abschluss.toTag := by
    simp [Fristlage.lage, fristlage_beginn]
  omega

/-- **Rechnung nach dem Wortlaut von § 8 Abs 2 Z 2:** Wird das Dokument an einem späteren Tag `d` ausgehändigt und
    rechnet man § 9 ab `d`, endet die Frist in beiden Lesarten des § 9 frühestens 14 Tage nach `d`. Ob ein vorher
    erloschenes Recht wieder auflebt, ist offen (Gegenlesart im Kopf). -/
theorem spaetere_aushaendigung_wortlaut (l : Lage833) (d : Datum) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr)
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
  { abschluss := ⟨2027, 7, 10⟩, informationen := some ⟨2027, 7, 10⟩, ruecktrittsformular := none,
    gleichzeitigAngeboten := false }

/-- Beispiel zu `ohneDokument_laeuft_bis_14`, `ohneDokument_nie_abgelaufen` und `ohneDokument_laeuft_gdw`: am 24. Juli
    2027 läuft die Frist; auch im Juli 2028 noch (Lesart `abschluss` bis 24. Juli 2028); am 25. Juli 2028 ist sie offen,
    ebenso 2030; ein Vertrag vom 22. Februar 2011 fällt nicht unter das TNG 2011, einer vom 23. Februar 2011 schon. -/
theorem ohneDokument_beispiel :
    standOhneDokument .teilzeitnutzung nieErhalten (tag 2027 7 24) = some .laeuft ∧
    standOhneDokument .teilzeitnutzung nieErhalten (tag 2028 7 24) = some .laeuft ∧
    standOhneDokument .teilzeitnutzung nieErhalten (tag 2028 7 25) = some .offen ∧
    standOhneDokument .teilzeitnutzung nieErhalten (tag 2030 1 15) = some .offen ∧
    standOhneDokument .teilzeitnutzung { nieErhalten with abschluss := ⟨2011, 2, 22⟩ } (tag 2011 3 1) = none ∧
    standOhneDokument .teilzeitnutzung { nieErhalten with abschluss := ⟨2011, 2, 23⟩ } (tag 2011 3 1) = some .laeuft ∧
    standOhneDokument .tauschsystem { nieErhalten with gleichzeitigAngeboten := true } (tag 2027 7 20) = none := by
  decide +kernel

/-- Beispiel: Vertrag am 10. Juli 2027, Informationen und Rücktrittsformular sofort, nur das Vertragsdokument fehlt. -/
def nurDokumentFehlt : Lage833 :=
  { nieErhalten with ruecktrittsformular := some ⟨2027, 7, 10⟩ }

/-- Beispiel zum Teilfall ‚nur das Dokument fehlt‘, beide Grenztage: Die 14 Tage nach dem 10. Juli 2027 enden am Samstag,
    24. Juli, und rücken auf Montag, den 26. Juli. Am 26. Juli läuft die Frist in beiden Lesarten, am 27. Juli ist sie offen. -/
theorem nurDokumentFehlt_grenze :
    standOhneDokument .teilzeitnutzung nurDokumentFehlt (tag 2027 7 26) = some .laeuft ∧
    standOhneDokument .teilzeitnutzung nurDokumentFehlt (tag 2027 7 27) = some .offen := by
  decide +kernel

/-- Beispiel zu `abschluss_hoechstens_380`: Der Abschluss am 10. Juli 2027 erreicht die Grenze (das Jahr enthält den
    29. Februar 2028). -/
example : endeGetrennt nieErhalten.fristlage.lage = tag 2027 7 10 + 380 := by decide +kernel

/-- Beispiel zu `spaetere_aushaendigung_wortlaut`: Kommt das Dokument erst am 1. September 2029, mehr als zwei Jahre nach
    dem Abschluss, endet die Frist frühestens am 15. September 2029. -/
example : tag 2029 9 1 + 14 ≤ endeGetrennt { nieErhalten.fristlage with dokument := ⟨2029, 9, 1⟩ }.lage :=
  (spaetere_aushaendigung_wortlaut nieErhalten ⟨2029, 9, 1⟩ (by decide) (by decide) (by decide +kernel)).2

end AustrianLawLean.TNG.OhneDokument
