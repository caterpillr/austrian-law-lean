import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Steiermärkisches Patientenentschädigungsgesetz: Entschädigung, Höchstbetrag, Antragsfristen (§§ 3, 5 PatEntschG Stmk)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 29. Dezember 2026 (Gesetzesnummer `20000022`): § 3 (`LST40020014`, seit 9. Juni 2016), § 5
(`LST40020016`, seit 9. Juni 2016), § 11 (`LST40022818`, seit 10. Juli 2018). Die Vorfassungen bis 8. Juni 2016 (§§ 3 und 5) sind gelesen, aber nicht modelliert: § 3 Abs 2 nannte 22.000 Euro, § 5 Abs 3 erklärte den Antrag bei anhängigem
Verfahren für ‚unzulässig‘. Für Tage davor antworten die Funktionen mit Stichtag `offen` (die Rechenfunktionen ohne Stichtag, `rueckzahlungCent` und `abdeckungRestanspruch`, rechnen nur Beträge). Quelle: Rechtsinformationssystem des Bundes (RIS) bzw. Landesrecht Steiermark, CC BY 4.0.

**Was nicht modelliert ist.** Die Entscheidung über die Höhe nach schadenersatzrechtlichen Grundsätzen (§ 3 Abs 2 Satz 2) und die
Härtefall-Frage selbst (Satz 3) sind Wertungen, die von außen kommen. Die Rückzahlung nach § 5 Abs 5 wird nur der Höhe nach gerechnet
(`rueckzahlungCent`), § 5 Abs 4 als Lesart der Restsumme (`abdeckungRestanspruch`). Die Pflicht zur Entscheidung „längstens binnen eines
Jahres“ (§ 5 Abs 6) ist eine Ordnungsvorschrift ohne genannte Folge und deshalb kein Ausschlussgrund; die übrigen Sätze des Abs 6
(Anhörung der antragstellenden Person, kein Rechtsmittel) sind Verfahrensregeln und nicht modelliert. § 4 (Zusammensetzung) und § 6
(Geschäftsordnung) sind Organisation.

**Zählweise (Annahmen).** Die Frist „binnen drei Jahren von dem Zeitpunkt an, in welchem der Schaden der/dem Geschädigten bekannt wurde“ endet am
Jahrestag des Kenntnistages (`Datum.plusJahre`, Klemmregel für den 29. Februar). Ob ein Fristende auf einen Samstag, Sonntag oder
Feiertag verschoben wird, ist keine Frage des Gesetzes selbst: Die Funktionen nehmen die offene Lesart (§ 33 Abs 2 AVG oder keine
Verschiebung) über `rechtzeitigMitOderOhneVerschiebung`; zwischen den beiden Enden steht `offen`. Die Frist nach Abs 2 (sechs
Monate nach der Rechtskraft) wird ebenso gerechnet.

**Schaden „bekannt“.** Der Tag, an dem der Schaden der geschädigten Person bekannt wurde, ist eine Eingabe. Das Modell kann nicht
entscheiden, wann ein Schaden bekannt wird.

## Geltungsbeginn

§ 3 Abs 2 und § 5 gelten in der Fassung, die § 14 Abs 3 mit der Novelle LGBl. Nr. 66/2016 zum 9. Juni 2016 in Kraft setzt (RIS: `LST40020014`
und `LST40020016`). § 3 Abs 1 wurde 2012 geändert (§ 14 Abs 2) und ist im Modell mit demselben Stichtag gerechnet; vor dem 9. Juni 2016 steht `offen` (Vorsicht, kein Ausschluss). Übergangsregeln für Schäden gibt das Gesetz nicht; § 13 nennt den 1. Jänner 2001
als Inkrafttreten. Gelesen: §§ 13, 14 (Novellen) samt Anmerkungen.

**Frühjahr 2020 (Lesart).** Ob die Nichteinrechnung vom 22. März bis 30. April 2020 (§ 2 Abs 1 Z 1 COVID-19-VwBG, § 2
1. COVID-19-JuBG) für diese Anträge gilt, ist offen: Die Kommission entscheidet ohne Rechtsanspruch und ihre Entscheidung ist
unanfechtbar (§ 3 Abs 3, § 5 Abs 6). Berührt die Frist den Zeitraum, antwortet das Modell bis zum so verlängerten Ende `offen`,
danach wie ohne das Gesetz (`bisEnde`).

Die Funktionen mit Stichtag antworten ab dem 9. Juni 2016 (`fassungStichtag`), davor `offen`.

**Überweisungs- und Berichtsfristen im Frühjahr 2020.** Das sind Fälligkeiten aus dem materiellen Recht zwischen Trägern, Fonds und
Landesregierung, keine Fristen in einem Verfahren vor Behörde oder Gericht: Die COVID-19-Regeln zu Verfahrensfristen sind darauf
nicht angewendet.

## Rechtsprechung

Suche nach dem Titel ‚Patientenentschädigungsgesetz‘ (Steiermark) im RIS ergab keinen Rechtssatz (Stand 29. Dezember 2026).
Die Suche mit dem Wort ‚Patientenentschädigung‘ fand beim VwGH ältere Entscheidungen zum Krankenanstaltenrecht; keine der zehn
neuesten legt dieses Gesetz aus.

`stichtag` ist der Tag der Beurteilung (welche Fassung gilt), nicht der Schadenstag. Dass die heutigen Grenzen auch für früher
eingetretene Schäden gelten, ist eine Lesart: Eine Übergangsregel dazu wurde nicht gefunden.

## Befunde

* **Die Frist des Abs 1 und die Nachfrist des Abs 2 sind verschiedene Wege:** Abs 2 öffnet nur, wenn das Urteil oder eine
  gleichartige Entscheidung der Schlichtungsstelle der Ärztekammer die Haftung als nicht oder nicht eindeutig gegeben nennt und
  die Klage deshalb abgewiesen wurde. Ohne eine solche Entscheidung bleibt von Abs 2 nur `nein` für diesen Weg; ob Abs 1 gilt,
  ändert das nicht (`antragRechtzeitig`). Ein Ansuchen vor der Rechtskraft steht nicht in diesem Fenster (`abs2_nie_vor_rechtskraft`).
* **Die Obergrenze von 35 000 Euro ist eine Grenze, kein fester Betrag** (`hoechstbetragSteht`): `ja` heißt nur, dass die Grenze
  der Zuerkennung nicht entgegensteht; darüber nur im Härtefall.

## Nicht modelliert

* § 1: Errichtung und Organe des Fonds, keine Rechtsfolge für Personen.
* § 2: Mittel des Fonds (Abs 1), Finanzmittel als Schranke der Zuerkennung (Abs 2 Satz 1), Übertragung in das Folgejahr (Abs 2 Satz 2).
Die Höhe im Einzelfall nach schadenersatzrechtlichen Grundsätzen (§ 3 Abs 2 Satz 2) und die Härtefall-Frage (Satz 3) sind Eingaben (`haerte`, Wertung).
* § 3 Abs 3: kein Rechtsanspruch; Aussage über die Zuerkennung, kein Tatbestand.
* § 4: Aufgaben und Zusammensetzung der Kommission.
* § 5 Abs 2a: Unterlagen und Entbindung von der Verschwiegenheit als Form des Ansuchens.
Die Anrechnung nach § 5 Abs 4 ist nur als Lesart der Restsumme gerechnet (`abdeckungRestanspruch`), die Frage, ob ein Anspruch die Entschädigung „abdeckt“, ist Wertung.
* § 5 Abs 5: Information und Pflicht zur Rückzahlung bei nachträglicher Drittleistung; die Höhe ist als Minimum in `rueckzahlungCent` gerechnet (Lesart).
* § 5 Abs 6: Entscheidung längstens binnen eines Jahres (Ordnungsvorschrift, keine Folge); Anhörung und Ausschluss des Rechtsmittels.
* § 6: Geschäftsordnung der Kommission (Beschlussfähigkeit, Abstimmung, Stimmenthaltung); § 6 Abs 3: Nachsicht von der Rückzahlung
  bei Härte (`rueckzahlungCent` rechnet ohne sie).
* § 7: Vorsitz.
* § 8: Aufsicht der Landesregierung.
* § 9: Geheimhaltung.
* § 10: Datenverarbeitung.
* § 11 Abs 2: Auskunftspflicht der Krankenanstaltenträger.
* § 11a: Personenbezogene Bezeichnungen.
* § 13: Inkrafttreten 1. Jänner 2001; Schadenstag steht nicht im Gesetz als Grenze (anders als in Salzburg und Tirol).
* § 14: Inkrafttreten der Novellen.


## Stellen ohne Rechenregel

@nicht-modelliert 20000022/p11@LST40022818/abs2: Verfahren und Behördenpflichten, keine Rechenregel
@nicht-modelliert 20000022/p3@LST40020014/abs3: weitere Ausschlüsse: nicht gerechnet
@nicht-modelliert 20000022/p5@LST40020016/abs2a: Verfahrensschritte: nicht gerechnet
@nicht-modelliert 20000022/p5@LST40020016/abs6: Verfahrensschritte: nicht gerechnet
-/

-- Modultabelle: §§ 3, 5, 11 Abs 1 Steiermärkisches Patientenentschädigungsgesetz (Entschädigung, Höchstbetrag, Fristen, Sperre, Abdeckung, Überweisung) | `abs2_nie_vor_rechtskraft`

namespace AustrianLawLean.StmkPatEG.Entschaedigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Die Fassung gilt ab dem 9. Juni 2016 (`LST40020014`, `LST40020016`); davor `offen`. -/
def fassungStichtag : Datum := ⟨2016, 6, 9⟩

/-- Träger der Krankenanstalt (§ 3 Abs 1: „öffentlichen oder privaten gemeinnützigen Krankenanstalten“). Tatsache, nicht Wertung. -/
inductive Traeger where
  | oeffentlich
  | privatGemeinnuetzig
  | privatAndere
  deriving DecidableEq, Repr

/-- Die Krankenanstalt ist öffentlich oder privat gemeinnützig (§ 3 Abs 1). Bei `privatAndere` fehlt der Tatbestand: `nein`.
@key 20000022/p3@LST40020014/abs1/satz1 -/
def traegerTatbestand (t : Traeger) : Wertung :=
  match t with
  | .privatAndere => .nein
  | _ => .ja

/-- § 3 Abs 1: Schaden durch die Behandlung (`durchBehandlung`) in einer Krankenanstalt, und entweder die Haftung des Rechtsträgers ist nicht eindeutig
gegeben (Z 1) oder sie fehlt bei einer seltenen, schwerwiegenden Komplikation mit erheblicher Schädigung (Z 2). `haftungUnklar` und
`seltenSchwerErheblich` sind Wertungen; `ja` heißt „steht fest“. `ja` heißt hier: der Tatbestand des Abs 1 ist erfüllt.
‚haftungNichtGegeben‘ ist die Haftung ‚nicht gegeben‘ (Z 2); die Wertungen stehen als Eingaben. Stelle: § 3 Abs 1.
@key 20000022/p3@LST40020014/abs1 -/
def voraussetzung (stichtag : Datum) (t : Traeger)
    (durchBehandlung haftungUnklar haftungNichtGegeben seltenSchwerErheblich : Wertung) : Wertung :=
  if Datum.lt stichtag fassungStichtag then .offen
  else Wertung.und (Wertung.und (traegerTatbestand t) durchBehandlung)
    (Wertung.oder haftungUnklar (Wertung.und haftungNichtGegeben seltenSchwerErheblich))

/-- § 3 Abs 2 Satz 1: „bis zu 35.000 Euro“, in Cent 3 500 000. -/
def hoechstbetragCent : Nat := 3500000

/-- § 3 Abs 2 Satz 1 und 3: Der Betrag (in Cent) bleibt bis zur Höchstgrenze; darüber nur in besonders gelagerten Härtefällen
(`haerte`). `ja` heißt: die Höchstgrenze steht der Zuerkennung nicht entgegen; `nein` heißt: über der Grenze ohne Härtefall.
Vor dem 9. Juni 2016 `offen`.
Stelle: § 3 Abs 2.
@key 20000022/p3@LST40020014/abs2/satz1, 20000022/p3@LST40020014/abs2/satz3 -/
def hoechstbetragSteht (stichtag : Datum) (betragCent : Nat) (haerte : Wertung) : Wertung :=
  if Datum.lt stichtag fassungStichtag then .offen
  else if betragCent ≤ hoechstbetragCent then .ja
  else haerte

/-- § 5 Abs 5: Die Rückzahlung ist höchstens der erhaltene Betrag und höchstens die nachträgliche Drittleistung (Lesart: Minimum, in Cent).
Stelle: § 5 Abs 5.
@key 20000022/p5@LST40020016/abs5 -/
def rueckzahlungCent (erhaltenCent drittleistungCent : Nat) : Nat := min erhaltenCent drittleistungCent

/-- Die Restsumme nach § 5 Abs 4. `zuerkanntCent` zählt nur Schadenersatzansprüche, die von den Schlichtungsstellen der
Ärztekammer, von privaten Versicherungsträgern oder durch rechtskräftiges Urteil des Zivilgerichtes zuerkannt wurden (ein
Vergleich mit dem Träger steht nicht in der Liste). Lesart des Wortes „insoweit“: der Betrag wird um sie gemindert; Cent, nicht
unter 0. Eine Lesart, kein Befund des Gesetzes über die Höhe.
Stelle: § 5 Abs 4.
@key 20000022/p5@LST40020016/abs4 -/
def abdeckungRestanspruch (zuLeistendCent zuerkanntCent : Nat) : Nat :=
  zuLeistendCent - zuerkanntCent

/-- Ist der Eingang in der Frist vom `beginn` bis zum rechnerischen Ende `ende`? `ja` bis zum Ende, `nein` nach dem verschobenen
Tag, dazwischen `offen` (Verschiebung nach § 33 Abs 2 AVG oder nicht). Berührt die Frist den 22. März bis 30. April 2020, bleibt
sie bis zum verlängerten Ende `offen` (Lesart). -/
def bisEnde (beginn ende eingang : Datum) : Wertung :=
  GrundverkehrFrist.offenBis (Fristende.rechtzeitigMitOderOhneVerschiebung ende eingang)
    (GrundverkehrFrist.beruehrt2020 beginn (GrundverkehrFrist.spaetestesEnde ende))
    (GrundverkehrFrist.endeMitOderOhne (GrundverkehrFrist.verlaengertAntrag beginn ende)) eingang

/-- § 5 Abs 1 Satz 2: „binnen drei Jahren von dem Zeitpunkt an, in welchem der Schaden … bekannt wurde“. Das Ende ist der
Jahrestag des Kenntnistages (`Datum.plusJahre`). Ein Eingang vor der Kenntnis des Schadens ist `offen`.
Stelle: § 5 Abs 1.
@key 20000022/p5@LST40020016/abs1/satz2 -/
def antragAbs1 (stichtag kenntnis eingang : Datum) : Wertung :=
  if Datum.lt stichtag fassungStichtag || Datum.lt eingang kenntnis then .offen
  else bisEnde kenntnis (kenntnis.plusJahre 3) eingang

/-- § 5 Abs 2: Nach Ablauf der Frist des Abs 1 ist ein Ansuchen innerhalb von sechs Monaten nach rechtskräftig abgeschlossenem
Zivilgerichtsverfahren möglich (`rechtskraft`, auch gleichartige Entscheidungen der Schlichtungsstellen), wenn die Klage
abgewiesen wurde, weil die Haftung für einen Behandlungsschaden nicht oder nicht eindeutig gegeben ist
(`abweisungWegenHaftung`). Ohne Entscheidung (`none`) ist dieser Weg zu: `nein` nur für diesen Weg, nicht für Abs 1. Ein
Ansuchen am Tag der Rechtskraft oder davor ist `offen`: Dieser Weg nennt nur die Zeit nach dem Abschluss.
Stelle: § 5 Abs 2.
@key 20000022/p5@LST40020016/abs2 -/
def antragAbs2 (stichtag : Datum) (rechtskraft : Option Datum) (eingang : Datum) (abweisungWegenHaftung : Wertung) : Wertung :=
  if Datum.lt stichtag fassungStichtag then .offen
  else match rechtskraft with
    | none => .nein
    | some rk =>
      Wertung.und abweisungWegenHaftung
        (if Datum.le eingang rk then .offen else bisEnde rk (rk.plusMonate 6) eingang)

/-- Das Ansuchen ist rechtzeitig nach Abs 1 oder nach Abs 2 (`oder`). -/
def antragRechtzeitig (stichtag kenntnis : Datum) (urteilRechtskraft : Option Datum) (eingang : Datum)
    (abweisungWegenHaftung : Wertung) : Wertung :=
  Wertung.oder (antragAbs1 stichtag kenntnis eingang) (antragAbs2 stichtag urteilRechtskraft eingang abweisungWegenHaftung)

/-- § 5 Abs 3: Solange ein Zivilgerichtsverfahren oder ein Verfahren bei den Schlichtungsstellen der Ärztekammer anhängig ist,
wird das Ansuchen nicht behandelt. `anhaengig` ist eine Tatsache. Ist es anhängig, `nein` (jetzt nicht zu behandeln); sonst `ja`.
Stelle: § 5 Abs 3.
@key 20000022/p5@LST40020016/abs3 -/
def behandlungJetzt (stichtag : Datum) (anhaengig : Bool) : Wertung :=
  if Datum.lt stichtag fassungStichtag then .offen
  else if anhaengig then .nein else .ja

/-- § 11 Abs 1: Die in einem Monat (`jahr`, `monat`) eingehobenen Beträge sind „bis spätestens zum Ende des jeweiligen
Folgemonats“ zu überweisen. `ja` bis dahin, `nein` nach dem verschobenen Tag, dazwischen `offen`. Unmöglicher Monat oder ein Tag
vor der Fassung vom 10. Juli 2018: `offen`.
@key 20000022/p11@LST40022818/abs1 -/
def ueberweisungRechtzeitig (stichtag : Datum) (jahr monat : Nat) (ueberwiesen : Datum) : Wertung :=
  if Datum.lt stichtag ⟨2018, 7, 10⟩ || jahr < 2001 || monat < 1 || 12 < monat then .offen
  else
    let ende := Datum.ofTag ((Datum.plusMonate ⟨jahr, monat, 1⟩ 2).toTag - 1)
    Fristende.rechtzeitigMitOderOhneVerschiebung ende ueberwiesen

/-! ## Beispiele und Sätze -/

/-- Die Grenze: bis 3 500 000 Cent ja; darüber nur mit Härtefall (`ja`), ohne Härtefall `nein`, offen bleibt offen. -/
example : hoechstbetragSteht ⟨2020, 1, 1⟩ 3500000 .nein = .ja := by decide +kernel

example : hoechstbetragSteht ⟨2020, 1, 1⟩ 3500001 .nein = .nein := by decide +kernel

example : hoechstbetragSteht ⟨2020, 1, 1⟩ 3500001 .offen = .offen := by decide +kernel

example : hoechstbetragSteht ⟨2020, 1, 1⟩ 3500001 .ja = .ja := by decide +kernel

/-- Vor der Fassung vom 9. Juni 2016 ist nichts entschieden. -/
example : hoechstbetragSteht ⟨2016, 6, 8⟩ 4000000 .nein = .offen := by decide +kernel

/-- Ausgewiesen: Jeder Betrag bis zur Grenze (einschließlich) ist ohne Härtefall zulässig. -/
theorem hoechstbetrag_grenze (s : Datum) (h : Datum.lt s fassungStichtag = false) (haerte : Wertung) (b : Nat) (hb : b ≤ hoechstbetragCent) :
    hoechstbetragSteht s b haerte = .ja := by
  unfold hoechstbetragSteht
  simp [h, hb]

/-- Beispiel für Abs 1: Kenntnis am 15. Juni 2020, Ende am 15. Juni 2023 (Donnerstag): der letzte Tag ist rechtzeitig, der nächste nicht. -/
example : antragAbs1 ⟨2024, 1, 1⟩ ⟨2020, 6, 15⟩ ⟨2023, 6, 15⟩ = .ja := by decide +kernel

example : antragAbs1 ⟨2024, 1, 1⟩ ⟨2020, 6, 15⟩ ⟨2023, 6, 16⟩ = .nein := by decide +kernel

/-- Antrag vor Kenntnis des Schadens: nicht entschieden. -/
example : antragAbs1 ⟨2024, 1, 1⟩ ⟨2020, 6, 15⟩ ⟨2020, 6, 14⟩ = .offen := by decide +kernel

/-- Ein Ende auf einen Samstag: Kenntnis am 10. Juni 2020 (Mittwoch), Ende am 10. Juni 2023 (Samstag): am Montag 12. Juni 2023 offen. -/
example : antragAbs1 ⟨2024, 1, 1⟩ ⟨2020, 6, 10⟩ ⟨2023, 6, 12⟩ = .offen := by decide +kernel

/-- Frühjahr 2020: Kenntnis am 10. April 2018, Ende 10. April 2021; bis zum verlängerten Ende im Mai 2021 `offen`, 2026 `nein`. -/
example : antragAbs1 ⟨2026, 12, 29⟩ ⟨2018, 4, 10⟩ ⟨2021, 4, 9⟩ = .ja
    ∧ antragAbs1 ⟨2026, 12, 29⟩ ⟨2018, 4, 10⟩ ⟨2021, 5, 10⟩ = .offen
    ∧ antragAbs1 ⟨2026, 12, 29⟩ ⟨2018, 4, 10⟩ ⟨2026, 12, 29⟩ = .nein := by decide +kernel

/-- Kenntnis am 21. März 2017: das Ende 21. März 2020 ist ein Samstag knapp vor dem Zeitraum, der verschobene Montag liegt darin. -/
example : antragAbs1 ⟨2026, 12, 29⟩ ⟨2017, 3, 21⟩ ⟨2020, 3, 24⟩ = .offen := by decide +kernel

/-- Abs 2 ohne Urteil ist für diesen Weg `nein`, Abs 1 bleibt davon unberührt. -/
example : antragAbs2 ⟨2024, 1, 1⟩ none ⟨2024, 1, 1⟩ .ja = .nein := by decide +kernel

/-- Abs 2: Urteil mit Abweisung wegen Haftung, Rechtskraft am 1. März 2024; das Ende nach sechs Monaten ist der 1. September 2024
(Sonntag). Eingang am 1. September ja; am 3. September nein (am 2. September bliebe es offen, wenn die Frist auf den Montag rückt). -/
example : antragAbs2 ⟨2025, 1, 1⟩ (some ⟨2024, 3, 1⟩) ⟨2024, 9, 1⟩ .ja = .ja := by decide +kernel

example : antragAbs2 ⟨2025, 1, 1⟩ (some ⟨2024, 3, 1⟩) ⟨2024, 9, 3⟩ .ja = .nein := by decide +kernel

/-- Ohne Abweisung wegen Haftung kein Weg nach Abs 2, auch innerhalb der Frist. -/
example : antragAbs2 ⟨2025, 1, 1⟩ (some ⟨2024, 3, 1⟩) ⟨2024, 8, 1⟩ .nein = .nein := by decide +kernel

/-- Ein Ansuchen lange vor der Rechtskraft steht nicht in diesem Fenster. -/
example : antragAbs2 ⟨2025, 1, 1⟩ (some ⟨2024, 3, 1⟩) ⟨2020, 6, 15⟩ .ja = .offen := by decide +kernel

/-- § 5 Abs 2 sagt für eine Zeit bis zur Rechtskraft nie `ja`. -/
theorem abs2_nie_vor_rechtskraft (s rk eingang : Datum) (a : Wertung) (h : Datum.le eingang rk = true) :
    antragAbs2 s (some rk) eingang a ≠ .ja := by
  unfold antragAbs2
  cases Datum.lt s fassungStichtag <;> cases a <;> simp [h, Wertung.und]

example : antragAbs2 ⟨2025, 1, 1⟩ (some ⟨2024, 3, 1⟩) ⟨2024, 3, 1⟩ .ja ≠ .ja :=
  abs2_nie_vor_rechtskraft _ _ _ _ (by decide +kernel)

/-- § 11 Abs 1: Beträge aus Jänner 2026 bis 28. Februar 2026 (Samstag); Montag 2. März offen, 3. März zu spät. -/
example : ueberweisungRechtzeitig ⟨2026, 12, 29⟩ 2026 1 ⟨2026, 2, 28⟩ = .ja
    ∧ ueberweisungRechtzeitig ⟨2026, 12, 29⟩ 2026 1 ⟨2026, 3, 2⟩ = .offen
    ∧ ueberweisungRechtzeitig ⟨2026, 12, 29⟩ 2026 1 ⟨2026, 3, 3⟩ = .nein
    ∧ ueberweisungRechtzeitig ⟨2026, 12, 29⟩ 2026 13 ⟨2026, 3, 3⟩ = .offen := by decide +kernel

/-- Abs 3: Ein anhängiges Verfahren hindert die Behandlung jetzt, ohne Verfahren ist sie möglich. -/
example : behandlungJetzt ⟨2025, 1, 1⟩ true = .nein := by decide +kernel

example : behandlungJetzt ⟨2025, 1, 1⟩ false = .ja := by decide +kernel

/-- Ausgewiesen: Ist der Schadenersatz mindestens so hoch wie der zu leistende Betrag, bleibt nichts zu leisten. -/
theorem abdeckung_null_wenn_voll (z s : Nat) (h : z ≤ s) : abdeckungRestanspruch z s = 0 := by
  unfold abdeckungRestanspruch
  omega

example : abdeckungRestanspruch 1000000 400000 = 600000 := by decide +kernel

example : abdeckungRestanspruch 400000 1000000 = 0 := by decide +kernel

/-- Voraussetzung: privat, nicht gemeinnützig: `nein`, egal welche Wertung. -/
example : voraussetzung ⟨2020, 1, 1⟩ .privatAndere .ja .ja .ja .ja = .nein := by decide +kernel

example : voraussetzung ⟨2020, 1, 1⟩ .oeffentlich .ja .offen .offen .nein = .offen := by decide +kernel

example : voraussetzung ⟨2020, 1, 1⟩ .privatGemeinnuetzig .ja .nein .ja .ja = .ja := by decide +kernel

/-- Ein Schaden, der nicht durch die Behandlung entstand, ist nicht erfasst. -/
example : voraussetzung ⟨2020, 1, 1⟩ .oeffentlich .nein .ja .ja .ja = .nein := by decide +kernel

end AustrianLawLean.StmkPatEG.Entschaedigung
