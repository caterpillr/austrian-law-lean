import AustrianLawLean.MSchG.Mutterschutz
import AustrianLawLean.Grundlagen.Datum

/-!
# Schutzfristen tagesgenau: Beschäftigungsverbote, Kündigungsschutzende, Karenzbeginn (§§ 3, 5, 10, 15 MSchG)

Fassung: RIS, geltende Fassung am 6. Dezember 2026, CC BY 4.0. Mutterschutzgesetz 1979 (MSchG,
Gesetzesnummer 10008464) § 3 (`NOR40262510`), § 5 (`NOR40057689`), § 10 (`NOR40178133`), § 15
(`NOR40255811`); ABGB § 902 (`NOR12018626`). Dieses Modul baut auf `MSchG/Mutterschutz` auf, das die
Fristen in ganzen Wochen und Monaten rechnet, und rechnet sie mit `Grundlagen/Datum` auf den Tag genau.

Zitate:
* **§ 3 Abs 1 MSchG:** „Werdende Mütter dürfen in den letzten acht Wochen vor der voraussichtlichen
  Entbindung (Achtwochenfrist) nicht beschäftigt werden.“
* **§ 3 Abs 2 MSchG:** „Die Achtwochenfrist (Abs. 1) ist auf Grund eines ärztlichen Zeugnisses zu
  berechnen. Erfolgt die Entbindung früher oder später als im Zeugnis angegeben, so verkürzt oder
  verlängert sich diese Frist entsprechend.“
* **§ 3 Abs 4 Satz 1 und 2 MSchG:** „Werdende Mütter haben, sobald ihnen ihre Schwangerschaft bekannt
  ist, dem Dienstgeber hievon unter Bekanntgabe des voraussichtlichen Geburtstermines Mitteilung zu
  machen. Darüber hinaus sind sie verpflichtet, innerhalb der vierten Woche vor dem Beginn der
  Achtwochenfrist (Abs. 1) den Dienstgeber auf deren Beginn aufmerksam zu machen.“
* **§ 5 Abs 1 MSchG:** „Dienstnehmerinnen dürfen bis zum Ablauf von acht Wochen nach ihrer Entbindung
  nicht beschäftigt werden. Bei Frühgeburten, Mehrlingsgeburten oder Kaiserschnittentbindungen beträgt
  diese Frist mindestens zwölf Wochen. Ist eine Verkürzung der Achtwochenfrist (§ 3 Abs. 1) vor der
  Entbindung eingetreten, so verlängert sich die Schutzfrist nach der Entbindung im Ausmaß dieser
  Verkürzung, höchstens jedoch auf 16 Wochen.“
* **§ 10 Abs 1 und 1a Satz 1 MSchG:** „Dienstnehmerinnen kann während der Schwangerschaft und bis zum
  Ablauf von vier Monaten nach der Entbindung rechtswirksam nicht gekündigt werden, es sei denn, daß dem
  Dienstgeber die Schwangerschaft beziehungsweise Entbindung nicht bekannt ist.“ „Eine Kündigung ist bis
  zum Ablauf von vier Wochen nach einer erfolgten Fehlgeburt rechtsunwirksam.“
* **§ 15 Abs 1 Satz 1 MSchG:** „Der Dienstnehmerin ist auf ihr Verlangen im Anschluss an die Frist des
  § 5 Abs. 1 und 2 Karenz gegen Entfall des Arbeitsentgelts bis zum Ablauf des 22. Lebensmonats des
  Kindes, soweit im Folgenden nicht anderes bestimmt ist, zu gewähren, wenn sie mit dem Kind im
  gemeinsamen Haushalt lebt.“
* **§ 902 Abs 1 und 2 ABGB:** „Eine durch Vertrag oder Gesetz bestimmte Frist ist vorbehaltlich anderer
  Festsetzung so zu berechnen, daß bei einer nach Tagen bestimmten Frist der Tag nicht mitgezählt wird,
  in welchen das Ereignis fällt, von dem der Fristenlauf beginnt.“ „Das Ende einer nach Wochen, Monaten
  oder Jahren bestimmten Frist fällt auf denjenigen Tag der letzten Woche oder des letzten Monats,
  welcher nach seiner Benennung oder Zahl dem Tage des Ereignisses entspricht, mit dem der Lauf der Frist
  beginnt, wenn aber dieser Tag in dem letzten Monat fehlt, auf den letzten Tag dieses Monats.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 6. Dezember 2026 beim Gericht `Justiz` unter dem alten Kurztitel **„MuttSchG“** (unter
„MSchG“ liefert das RIS das Markenschutzgesetz; `MSchG/Mutterschutz` nennt dieselben Rechtssätze): `ris.py judikatur "MuttSchG §5"` (22 Treffer) und `"MuttSchG §3"`
(35 Treffer), die Rechtssätze im Wortlaut gelesen.
* **OGH RS0106549** (10ObS2248/96b, 10ObS2249/96z, 10ObS41/99y): „Die Berechnung der Schutzfrist ist
  jeweils so vorzunehmen, daß die Verkürzung der Schutzfrist vor der Geburt (§ 3 Abs 1) zu den in § 5 Abs
  1 Sätze 1 und 2 MSchG angeführten Fristen hinzuzurechnen ist, wobei die Höchstdauer nach der
  Entbindung mit 16 Wochen begrenzt ist.“
* **OGH RS0106550** (dieselben Entscheidungen): „Die Verlängerung der nach der Geburt liegenden
  Schutzfrist darf nur im Ausmaß der durch die Geburt stattgefundenen Verkürzung der Achtwochenfrist des
  § 3 Abs 1 MSchG, höchstens aber auf 16 Wochen erfolgen, so daß nicht immer die volle Verkürzung der
  Schutzfrist vor der Geburt nach der Geburt "nachgeliefert" wird.“
* **OGH RS0106548** (dieselben): „Nach Wortlaut und Normzweck ist § 5 Abs 1 Satz 3 MSchG so auszulegen,
  daß die Schutzfrist nach der Entbindung seit 1.1.1993 (Novellierung durch das ArbBG, BGBl 1992/833)
  höchstens 16 Wochen beträgt und die Schutzfrist insgesamt, also unter Einbeziehung der Schutzfrist vor
  der Entbindung, länger als 16 Wochen sein kann.“
* **OGH RS0070615** (10ObS181/89 u. a., zuletzt 10ObS41/99y): „Wurde die Dienstnehmerin infolge eines
  Beschäftigungsverbotes nach § 3 Abs 3 MuttSchG vor der Entbindung insgesamt zumindest acht Wochen nicht
  beschäftigt, so verlängert sich die achtwöchige Schutzfrist nach der Entbindung auch dann nicht, wenn
  die Entbindung vor dem angenommenen Zeitpunkt stattfand. Der Dienstnehmerin gebührt daher Wochengeld
  nur für die Dauer von acht Wochen nach der Entbindung.“
* **OGH RS0070688** (4Ob57/75): „Die Verletzung der Mitteilungspflicht nach § 3 Abs 4 MuttSchG hat
  keineswegs den Verlust des Kündigungsschutzes zur Folge.“ (Das Modell prüft die Meldung nach § 3 Abs 4
  nur als Frist, nicht als Voraussetzung eines Rechts.)
* Zu § 10 (Kündigungsschutz, Abfrage `"MuttSchG §10"`, 62 Treffer) und § 12 siehe
  `MSchG/Entlassungsschutz`. Zum **Ende der Viermonatsfrist** (Fristende am Tag, der dem Entbindungstag
  entspricht, oder einen Tag früher) wurde kein Rechtssatz und keine Entscheidung gefunden (Issue #99,
  teilweise, Stand 9. Dezember 2026): ergänzende Volltextsuchen im RIS (Entscheidungstexte, Gericht `Justiz`,
  Wortkombinationen aus Entbindung, Kündigungsschutz, Monate, Fristende, Tag) ergaben keine Entscheidung, die
  das Fristende des § 10 Abs 1 an einem Datum festmacht; auch die Websuche und die Entscheidungstexte
  9ObA207/93, 8ObS25/04s, 9ObA274/99f, 8Ob2092/96x, 9ObA133/19b nennen die Frist nur im Gesetzeswortlaut oder
  im Vorbringen der Parteien (in 8ObS25/04s trägt die Klägerin vor, bei Entbindung am 9. 1. 2001 hätte
  „frühestens per 10. 5. 2001“ gekündigt werden können; das ist Parteivorbringen, der OGH entscheidet darüber
  nicht). Das Modul rechnet daher streng nach § 902 Abs 2 ABGB (`volleMonateSeit`,
  `geschuetztNachEntbindungAm`) und kennzeichnet den Gegenpunkt unter „Spannungen“.
* Zu § 15 (Abfrage `"MuttSchG §15"`, 57 Treffer): kein Rechtssatz zur Berechnung des Endes des 22.
  Lebensmonats gefunden. Im Entscheidungstext **10ObS117/14z** (im RIS im Volltext gelesen) zitiert der OGH
  zur Karenz Materialien zum KBGG: die gesetzliche Karenz „endet daher spätestens am Tag vor dem zweiten
  Geburtstag des Kindes“. Das stützt Annahme (4) für das zweite Lebensjahr, nicht ausdrücklich für den 22.
  Lebensmonat.

## Spannungen

### Issue #99: Ende der Viermonatsfrist nach der Entbindung, Vortag oder entsprechender Tag (offen)
**Art:** Analogie

**Wortlaut:** § 10 Abs 1 MSchG: „bis zum Ablauf von vier Monaten nach der Entbindung“ (`NOR40178133`); § 902 Abs 2 ABGB: „Das Ende einer nach Wochen, Monaten oder Jahren bestimmten Frist fällt auf denjenigen Tag der letzten Woche oder des letzten Monats, welcher nach seiner Benennung oder Zahl dem Tage des Ereignisses entspricht“ (`NOR12018626`).

**Rechtsprechung:** Zum Fristende des § 10 Abs 1 MSchG gibt es keine gefundene Entscheidung. Gegenpunkt nur als **Analogie** (nicht zu § 10 MSchG): OGH 10ObS148/14h, 22. 10. 2015 (`ECLI:AT:OGH0002:2015:010OBS00148.14H.1022.000`, `JJT_20151022_OGH0002_010OBS00148_14H0000_000`, Kinderbetreuungsgeld): „Ein Lebensmonat endet an dem Tag, der dem nach seiner Zahl dem Geburtstag entsprechenden Tag vorangeht (vgl ErläutRV 620 BlgNR 21. GP 62 zum KBGG). Denn die Berechnung von Altersstufen ist nicht nach § 902 Abs 2 ABGB vorzunehmen; der Tag der Geburt wird mitgerechnet“. Ebenso OGH 10ObS160/20g, 26. 2. 2021 (`JJT_20210226_OGH0002_010OBS00160_20G0000_000`): „Die Berechnung von Altersstufen ist nicht nach § 902 Abs 2 ABGB vorzunehmen: Der Tag der Geburt wird mitgerechnet.“ (Dieselbe Randzahl setzt davon ausdrücklich die Berechnung von Fristen ab: „anders hingegen zur Berechnung der Frist des § 5a Abs 2 KBGG: 10 ObS 90/20p“; diese Entscheidung wurde nicht gelesen. Für Fristen spricht das eher für § 902 Abs 2, also für das Modell.) Beide betreffen die Vollendung von Lebensmonaten des Kindes (Altersstufe), nicht eine Frist „nach der Entbindung“; sie stützen daher die Annahme (4) zur Karenz (22. Lebensmonat), nicht ohne Weiteres das Ende der Frist des § 10 Abs 1. Dieselbe Gedankenlinie bei VwGH 95/08/0240 (siehe `Grundlagen/Lebensalter`): bei Dauerzuständen sei der fristauslösende Tag einzubeziehen; wer § 10 Abs 1 so versteht (Schutz als Dauerzustand bis zum Alter des Kindes von vier Monaten), käme zum Ende am Vortag des entsprechenden Tages. Der OGH hat das für § 10 Abs 1 nicht ausgesprochen.

**Modell:** Das Modell folgt dem Wortlaut mit § 902 Abs 2 ABGB: Der entsprechende Tag ist noch geschützt (`geschuetztNachEntbindungAm`). Die andere Lesart zeigt `lesart_vortag_unterschied` am Grenztag.

Sonst keine Spannung: Dass der Wortlaut des § 5 Abs 1 bei Früh-, Mehrlings- und Kaiserschnittgeburt mit verkürzter
Achtwochenfrist die Dauer offen lässt und der OGH (RS0106549, RS0106550, RS0106548) addiert, ist eine
Präzisierung einer Lücke, keine Abweichung vom Wortlaut: Der Satz „verlängert sich ... im Ausmaß dieser
Verkürzung“ sagt nicht, wozu sie hinzukommt. Das Modell (`Mutterschutz.schutzfristNachWochen`,
`schutzfristNachTage`) rechnet wie der OGH.

## Befunde

* **Drei Fristen, tagesgenau (`verbotTage`, `verbot_normal_113`):** Bei einer normalen Geburt, die
  höchstens zum voraussichtlichen Termin erfolgt, dauert das Beschäftigungsverbot insgesamt 113 Tage:
  56 Tage davor (ab dem Beginn der Achtwochenfrist), der Tag der Entbindung und 56 Tage danach, also 16
  Wochen und ein Tag. Kommt das Kind später, wird es um genau diese Tage länger (`verbot_spaet`).
* **Besondere Geburt (`verbot_besonders_zwischen`, `verbot_besonders_141`):** Bei Früh-, Mehrlings- oder
  Kaiserschnittgeburt beträgt das Verbot, wenn das Kind nicht nach dem Termin kam und keine Freistellung
  nach § 3 Abs 3 vorlag, mindestens 113 und höchstens 141 Tage. Genau 141 Tage (20 Wochen und ein Tag)
  gelten, wenn mindestens 28 Tage der Achtwochenfrist vor der Entbindung verstrichen sind; kam das Kind
  früher, deckelt die 16-Wochen-Grenze nach der Entbindung (OGH RS0106550) und das Verbot ist kürzer (bei
  `p` Tagen vor der Entbindung `113 + p`). Eine frühere Geburt verlängert das Verbot daher nicht immer.
* **Verkürzung wird nicht immer nachgeliefert (`nach_hoechstens_112`, `fruehgeburt_beispiel`):** Die
  Schutzfrist nach der Entbindung ist nie länger als 112 Tage.
* **Freistellung vor der Geburt (`freistellung_keine_verlaengerung`):** Wer nach § 3 Abs 3 mindestens
  acht Wochen vor der Entbindung freigestellt war, bekommt bei früher Geburt keine Verlängerung nach
  der Entbindung (OGH RS0070615); ohne Freistellung schon.
* **Wochen und Tage stimmen überein (`nach_tage_wochen`):** Die Tagesrechnung ist das Siebenfache der
  Wochenrechnung in `Mutterschutz.schutzfristNachWochen`.
* **Der letzte geschützte Tag (`grenztag_stimmt`):** Nach § 902 Abs 2 ABGB ist der Tag, der dem
  Entbindungstag entspricht, der letzte geschützte Tag (Entbindung 15. 3., letzter geschützter Tag 15. 7.).
  `volleMonateSeit` zählt die Monatsfristen, die vor dem Kündigungstag abgelaufen sind, und füttert damit
  `Mutterschutz.kuendigung`; beide Zählungen stimmen überein. (Früher zählte das Modul „volle Monate“ und
  hielt den 15. 7. schon für ungeschützt.)

**Annahmen:** (1) Die Achtwochenfrist beginnt 56 Tage vor dem voraussichtlichen Termin (der Tag des
Termins ist der erste Tag nach den „letzten acht Wochen“; § 902 Abs 2 ABGB sinngemäß rückwärts gezählt) und
der Entbindungstag zählt zum Verbot (so rechnet auch § 162 Abs 1 ASVG, der ihn eigens nennt). (2) Die acht
Wochen nach der Entbindung beginnen am Tag nach der Entbindung (§ 902 Abs 1 ABGB) und enden mit dem Tag, der
56 Tage später liegt. (3) „In der vierten Woche vor dem Beginn der Achtwochenfrist“ heißt die Tage 28 bis 22
vor dem Beginn (Annahme; das Gesetz sagt nichts zur Zählung). (4) Der Karenzanspruch beginnt am Tag nach dem
Ende der Schutzfrist; der 22. Lebensmonat endet mit dem Tag vor dem Tag, der dem Geburtstag im 22. Monat
entspricht (die Lebensmonate zählen ab dem Geburtstag als erstem Tag; Annahme in Anlehnung an die Zählung
von Lebensjahren in `Grundlagen/Lebensalter` und an die Materialien zum zweiten Lebensjahr, siehe oben; kein
Rechtssatz zum 22. Lebensmonat). (5) Alle Daten liegen
nach dem 1. Jänner 2000 (`Grundlagen/Datum`).

## Nicht modelliert

* Arbeitsunfähigkeit nach der Entbindung über die Fristen hinaus (§ 5 Abs 2), Verbote bestimmter Arbeiten
  (§ 5 Abs 3), behördliche Maßnahmen (§ 5 Abs 4), das Beschäftigungsverbot bei Fehlgeburt oder Totgeburt,
  der Zeitpunkt, zu dem das ärztliche Zeugnis (Abs 2) fehlt, und die Folgen einer unterlassenen Meldung.
* Die Länge der Freistellung nach § 3 Abs 3 unter acht Wochen: Für diesen Fall gibt es keinen Rechtssatz;
  das Modell rechnet ohne Rücksicht auf die Freistellung (nur ab 56 Tagen wirkt sie, `Geburt.freistellung`).
* Was bei „Mehrlingsgeburt“ oder „Frühgeburt“ medizinisch zählt (`Geburt.besonders` ist ein Parameter),
  Adoptiv- und Pflegemütter (§ 5 Abs 3 ff. bleibt offen), die Karenz im Einzelnen (Meldefristen, Teilung,
  Alleinerziehende) und der Kündigungsschutz bei Karenz und Teilzeit.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.MSchG.Schutzfristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum (toTag plusTage ofTag plusMonate vortag)

/-! ## Die Geburt und die Achtwochenfrist -/

/-- Die Eckdaten einer Geburt: der im ärztlichen Zeugnis angegebene voraussichtliche Termin (§ 3 Abs 2),
    die tatsächliche Entbindung, ob eine Früh-, Mehrlings- oder Kaiserschnittgeburt vorliegt (§ 5 Abs 1
    Satz 2) und für wie viele Tage vor der Entbindung die Dienstnehmerin nach § 3 Abs 3 freigestellt
    war. -/
structure Geburt where
  /-- Voraussichtlicher Entbindungstermin laut ärztlichem Zeugnis (§ 3 Abs 2). -/
  voraussichtlich : Datum
  /-- Tag der tatsächlichen Entbindung. -/
  tatsaechlich : Datum
  /-- Früh-, Mehrlings- oder Kaiserschnittgeburt (§ 5 Abs 1 Satz 2). -/
  besonders : Bool := false
  /-- Tage unmittelbar vor der Entbindung, in denen ein Beschäftigungsverbot nach § 3 Abs 3 galt. -/
  freistellung : Nat := 0
  deriving DecidableEq, Repr

/-- Das Datum `n` Tage vor `d` (für Daten ab dem 1. 1. 2000 und `n ≤ Tageszahl von d`). -/
def minusTage (d : Datum) (n : Nat) : Datum := ofTag (toTag d - n)

/-- § 3 Abs 1 und 2: Beginn der Achtwochenfrist, 56 Tage vor dem voraussichtlichen Termin. -/
def beginnAchtwochenfrist (g : Geburt) : Datum := minusTage g.voraussichtlich 56

/-- § 3 Abs 1 und 2 Satz 2: Zahl der Tage der Achtwochenfrist, die vor der Entbindung gelegen sind. Kommt
    das Kind früher, verkürzt sich die Frist; kommt es später, verlängert sie sich um die Tage nach dem
    Termin (mehr als 56). Der Entbindungstag zählt nicht dazu. -/
def tageVorEntbindung (g : Geburt) : Nat := toTag g.tatsaechlich - (toTag g.voraussichtlich - 56)

/-- § 5 Abs 1 Satz 3: Um wie viele Tage sich die Achtwochenfrist vor der Entbindung verkürzt hat. Nach
    OGH RS0070615 zählt nichts, wenn die Dienstnehmerin schon mindestens acht Wochen (56 Tage) vor der
    Entbindung nach § 3 Abs 3 freigestellt war. -/
def verkuerzungTage (g : Geburt) : Nat :=
  if 56 ≤ g.freistellung then 0 else 56 - tageVorEntbindung g

/-! ## Die Schutzfrist nach der Entbindung (§ 5 Abs 1) -/

/-- § 5 Abs 1 mit OGH RS0106549 und RS0106550: Die Verkürzung wird zu den Fristen der Sätze 1 und 2
    (56 Tage, bei besonderer Geburt 84 Tage) hinzugerechnet, höchstens 112 Tage (16 Wochen). -/
def schutzfristNachTage (besonders : Bool) (verkuerzung : Nat) : Nat :=
  min 112 ((if besonders then 84 else 56) + verkuerzung)

/-- Die Tage der Schutzfrist nach der Entbindung einer Geburt. -/
def nachTage (g : Geburt) : Nat := schutzfristNachTage g.besonders (verkuerzungTage g)

/-- Das letzte Datum der Schutzfrist nach der Entbindung (§ 5 Abs 1, § 902 Abs 1 ABGB: der
    Entbindungstag zählt nicht mit). -/
def endeSchutzfristNach (g : Geburt) : Datum := plusTage g.tatsaechlich (nachTage g)

/-- Die Gesamtdauer des Beschäftigungsverbots in Tagen: Tage vor der Entbindung, der Entbindungstag und
    die Tage danach (§§ 3, 5). -/
def verbotTage (g : Geburt) : Nat := tageVorEntbindung g + 1 + nachTage g

/-- Erster Tag des Beschäftigungsverbots: der Beginn der Achtwochenfrist, bei früherer Entbindung der
    Tag der Entbindung (§ 3 Abs 2 Satz 2). -/
def ersterTagVerbot (g : Geburt) : Datum :=
  if toTag g.tatsaechlich < toTag g.voraussichtlich - 56 then g.tatsaechlich else beginnAchtwochenfrist g

/-- Darf die Dienstnehmerin am `tag` nicht beschäftigt werden (§ 3 Abs 1, § 5 Abs 1)? Vom ersten Tag des
    Verbots bis zum Ende der Schutzfrist nach der Entbindung. -/
def verbotAm (g : Geburt) (tag : Datum) : Bool :=
  decide (toTag (ersterTagVerbot g) ≤ toTag tag) && decide (toTag tag ≤ toTag (endeSchutzfristNach g))

/-- Beginn der Karenz: der Tag nach dem Ende der Schutzfrist (§ 15 Abs 1: „im Anschluss an die Frist des
    § 5 Abs. 1 und 2“). -/
def karenzBeginn (g : Geburt) : Datum := plusTage g.tatsaechlich (nachTage g + 1)

/-- Ende der Karenz nach `lebensmonate` Lebensmonaten (22 oder 24, `Mutterschutz.karenzEndeLebensmonat`):
    der Tag vor dem Tag, der dem Tag der Entbindung nach `lebensmonate` Monaten entspricht (Annahme 4). -/
def karenzEnde (g : Geburt) (lebensmonate : Nat) : Datum := vortag (plusMonate g.tatsaechlich lebensmonate)

/-- § 3 Abs 4 Satz 2: Hat die werdende Mutter den Dienstgeber innerhalb der vierten Woche vor dem Beginn der
    Achtwochenfrist auf deren Beginn aufmerksam gemacht (Tage 28 bis 22 vor dem Beginn, Annahme 3)? -/
def hinweisRechtzeitig (g : Geburt) (hinweis : Datum) : Bool :=
  decide (toTag g.voraussichtlich - 56 - 28 ≤ toTag hinweis) &&
    decide (toTag hinweis ≤ toTag g.voraussichtlich - 56 - 22)

/-! ## Sätze zu den Fristen -/

/-- Die Tagesrechnung ist das Siebenfache der Wochenrechnung in `Mutterschutz`: Ganze Wochen der
    Verkürzung werden zu Tagen. -/
theorem nach_tage_wochen (b : Bool) (w : Nat) :
    schutzfristNachTage b (7 * w) = 7 * Mutterschutz.schutzfristNachWochen b w := by
  unfold schutzfristNachTage Mutterschutz.schutzfristNachWochen
  by_cases hb : b = true <;> simp [hb] <;> omega

/-- Die Schutzfrist nach der Entbindung ist nie länger als 16 Wochen (112 Tage). -/
theorem nach_hoechstens_112 (b : Bool) (v : Nat) : schutzfristNachTage b v ≤ 112 := by
  unfold schutzfristNachTage; omega

/-- Mehr Verkürzung vor der Geburt bedeutet nie eine kürzere Schutzfrist danach. -/
theorem nach_monoton (b : Bool) (v v' : Nat) (h : v ≤ v') :
    schutzfristNachTage b v ≤ schutzfristNachTage b v' := by
  unfold schutzfristNachTage; omega

/-- Befund: Eine normale Geburt, die höchstens zum voraussichtlichen Termin erfolgt (ohne Freistellung),
    hat ein Beschäftigungsverbot von 113 Tagen: 56 vor der Entbindung, der Entbindungstag, 56 danach. -/
theorem verbot_normal_113 (g : Geburt) (hb : g.besonders = false) (hf : g.freistellung = 0)
    (h56 : 56 ≤ toTag g.voraussichtlich) (hle : toTag g.tatsaechlich ≤ toTag g.voraussichtlich) :
    verbotTage g = 113 := by
  simp only [verbotTage, nachTage, verkuerzungTage, tageVorEntbindung, schutzfristNachTage, hb, hf]
  simp
  omega

/-- Befund: Kommt das Kind `s` Tage nach dem Termin (ohne Freistellung, normale Geburt), dauert das
    Verbot 113 plus `s` Tage. -/
theorem verbot_spaet (g : Geburt) (hb : g.besonders = false) (hf : g.freistellung = 0)
    (h56 : 56 ≤ toTag g.voraussichtlich) (s : Nat) (hs : toTag g.tatsaechlich = toTag g.voraussichtlich + s) :
    verbotTage g = 113 + s := by
  simp only [verbotTage, nachTage, verkuerzungTage, tageVorEntbindung, schutzfristNachTage, hb, hf]
  simp
  omega

/-- Befund: Bei Früh-, Mehrlings- oder Kaiserschnittgeburt (nach der Rechtsprechung) ist das Verbot,
    wenn das Kind nicht nach dem Termin kam und keine Freistellung vorlag, mindestens 113 und höchstens
    141 Tage lang. -/
theorem verbot_besonders_zwischen (g : Geburt) (hb : g.besonders = true) (hf : g.freistellung = 0)
    (h56 : 56 ≤ toTag g.voraussichtlich) (hle : toTag g.tatsaechlich ≤ toTag g.voraussichtlich) :
    113 ≤ verbotTage g ∧ verbotTage g ≤ 141 := by
  simp only [verbotTage, nachTage, verkuerzungTage, tageVorEntbindung, schutzfristNachTage, hb, hf]
  simp
  omega

/-- Befund: Waren mindestens 28 und höchstens 56 Tage der Achtwochenfrist vor der Entbindung verstrichen
    (und keine Freistellung, besondere Geburt), dauert das Verbot genau 141 Tage. -/
theorem verbot_besonders_141 (g : Geburt) (hb : g.besonders = true) (hf : g.freistellung = 0)
    (h1 : 28 ≤ tageVorEntbindung g) (h2 : tageVorEntbindung g ≤ 56) :
    verbotTage g = 141 := by
  simp only [verbotTage, nachTage, verkuerzungTage, schutzfristNachTage, hb, hf]
  simp
  omega

/-- Befund (OGH RS0070615): Mit einer Freistellung von mindestens 56 Tagen vor der Entbindung gibt es
    keine Verlängerung nach der Entbindung: bei normaler Geburt bleibt es bei 56 Tagen, wie früh das Kind
    auch kommt. -/
theorem freistellung_keine_verlaengerung (g : Geburt) (hb : g.besonders = false) (hf : 56 ≤ g.freistellung) :
    nachTage g = 56 := by
  simp only [nachTage, verkuerzungTage, schutzfristNachTage, hb]
  simp [hf]

/-- Eine Kaiserschnittgeburt drei Wochen vor dem Beginn der Achtwochenfrist (Verkürzung 21 Tage): nach dem
    OGH 84 plus 21 gleich 105 Tage, in Wochen zwölf plus drei gleich 15. -/
theorem besondere_geburt_verkuerzt :
    schutzfristNachTage true 21 = 105 ∧ Mutterschutz.schutzfristNachWochen true 3 = 15 := by
  decide

/-- Die Obergrenze: Bei einer Verkürzung von 40 oder 56 Tagen wäre `84 + 40` gleich 124 bzw. `84 + 56`
    gleich 140; die Frist nach der Entbindung ist auf 112 Tage (16 Wochen) gedeckelt. -/
theorem fruehgeburt_beispiel :
    schutzfristNachTage true 56 = 112 ∧ schutzfristNachTage true 40 = 112 ∧
    schutzfristNachTage false 56 = 112 ∧ schutzfristNachTage false 3 = 59 ∧
    schutzfristNachTage true 0 = 84 := by
  decide

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Marlene: Kaiserschnitt am voraussichtlichen Termin, Mittwoch, 14. Oktober 2026. Die Achtwochenfrist
    beginnt am 19. August 2026; das Verbot endet am 6. Jänner 2027 (84 Tage nach dem 14. Oktober); die
    Karenz beginnt am 7. Jänner 2027 und endet mit dem 22. Lebensmonat am 13. August 2028. Gesamt 141
    Tage. -/
theorem marlene_fristen :
    let g : Geburt := ⟨⟨2026, 10, 14⟩, ⟨2026, 10, 14⟩, true, 0⟩
    beginnAchtwochenfrist g = ⟨2026, 8, 19⟩ ∧ endeSchutzfristNach g = ⟨2027, 1, 6⟩ ∧
    karenzBeginn g = ⟨2027, 1, 7⟩ ∧
    karenzEnde g (Mutterschutz.karenzEndeLebensmonat false false) = ⟨2028, 8, 13⟩ ∧
    verbotTage g = 141 ∧ verbotAm g ⟨2026, 8, 18⟩ = false ∧ verbotAm g ⟨2026, 8, 19⟩ = true ∧
    verbotAm g ⟨2027, 1, 6⟩ = true ∧ verbotAm g ⟨2027, 1, 7⟩ = false := by
  decide +kernel

/-- Nina: normale Geburt am 9. November 2026, fünf Tage nach dem Termin 4. November: 56 plus 5 Tage
    davor, Entbindungstag, 56 danach: 118 Tage, Ende der Schutzfrist am 4. Jänner 2027. Käme das Kind
    stattdessen schon am 14. Oktober (21 Tage vor dem Termin, normale Geburt), wäre die Achtwochenfrist um
    21 Tage verkürzt und die Schutzfrist danach 56 plus 21 gleich 77 Tage lang; war Nina mindestens 56 Tage
    vor der Entbindung freigestellt, bleibt es bei 56 Tagen (OGH RS0070615). -/
theorem nina_fristen :
    verbotTage ⟨⟨2026, 11, 4⟩, ⟨2026, 11, 9⟩, false, 0⟩ = 118 ∧
    endeSchutzfristNach ⟨⟨2026, 11, 4⟩, ⟨2026, 11, 9⟩, false, 0⟩ = ⟨2027, 1, 4⟩ ∧
    nachTage ⟨⟨2026, 11, 4⟩, ⟨2026, 10, 14⟩, false, 0⟩ = 77 ∧
    nachTage ⟨⟨2026, 11, 4⟩, ⟨2026, 10, 14⟩, false, 56⟩ = 56 := by
  decide +kernel

/-- Der Hinweis nach § 3 Abs 4 Satz 2 ist rechtzeitig, wenn er in den Tagen 28 bis 22 vor dem Beginn der
    Achtwochenfrist erfolgt: Termin 14. Oktober, Beginn 19. August, Fenster 22. Juli bis 28. Juli 2026. -/
theorem hinweis_beispiele :
    let g : Geburt := ⟨⟨2026, 10, 14⟩, ⟨2026, 10, 14⟩, true, 0⟩
    hinweisRechtzeitig g ⟨2026, 7, 22⟩ = true ∧ hinweisRechtzeitig g ⟨2026, 7, 28⟩ = true ∧
    hinweisRechtzeitig g ⟨2026, 7, 21⟩ = false ∧ hinweisRechtzeitig g ⟨2026, 7, 29⟩ = false := by
  decide +kernel

/-! ## Ende des Kündigungsschutzes (§ 10 Abs 1 und 1a) -/

/-- Wie viele Monatsfristen (§ 902 Abs 2 ABGB), gerechnet ab der Entbindung `b`, vor dem Tag `k` schon
    abgelaufen sind (höchstens 12): Die Frist von `m` Monaten endet mit dem Tag `plusMonate b m`, ist also
    am Tag `k` erst abgelaufen, wenn dieser Tag davor liegt. -/
def volleMonateSeit (b k : Datum) : Nat :=
  ((List.range 13).filter (fun m => Datum.lt (plusMonate b m) k)).length - 1

/-- § 10 Abs 1 nach § 902 Abs 2 ABGB: Der Kündigungsschutz nach der Entbindung dauert „bis zum Ablauf von
    vier Monaten“. Das Fristende fällt auf den Tag, der dem Entbindungstag entspricht (`plusMonate b 4`);
    an diesem Tag ist die Kündigung noch rechtsunwirksam (Annahme: der Tag zählt bis zu seinem Ende). -/
def geschuetztNachEntbindungAm (b k : Datum) : Bool := Datum.le k (plusMonate b 4)

/-- § 10 Abs 1a: bis zum Ablauf von vier Wochen nach der Fehlgeburt, der Tag 28 Tage danach ist noch
    geschützt. -/
def geschuetztNachFehlgeburtAm (f k : Datum) : Bool := Datum.le k (plusTage f 28)

/-- Der Schutz nach `Mutterschutz.inSchutzfrist` bei Zählung der abgelaufenen Monatsfristen (weniger als
    vier). -/
def geschuetztNachModulAm (b k : Datum) : Bool :=
  Mutterschutz.inSchutzfrist (.nachEntbindung (volleMonateSeit b k))

/-- Befund: Die Zählung nach § 902 Abs 2 ABGB (`geschuetztNachEntbindungAm`) und die Zählung des Moduls
    (`geschuetztNachModulAm`) stimmen überein, auch am Grenztag: Bei der Entbindung am 15. März 2026 ist der
    15. Juli 2026 noch geschützt, der 16. Juli nicht mehr (Schaltjahr und Monatsende: Entbindung am
    31. Oktober 2026, der 28. Februar 2027 ist noch geschützt). -/
theorem grenztag_stimmt :
    (geschuetztNachEntbindungAm ⟨2026, 3, 15⟩ ⟨2026, 7, 14⟩ = true ∧
     geschuetztNachModulAm ⟨2026, 3, 15⟩ ⟨2026, 7, 14⟩ = true) ∧
    (geschuetztNachEntbindungAm ⟨2026, 3, 15⟩ ⟨2026, 7, 15⟩ = true ∧
     geschuetztNachModulAm ⟨2026, 3, 15⟩ ⟨2026, 7, 15⟩ = true) ∧
    (geschuetztNachEntbindungAm ⟨2026, 3, 15⟩ ⟨2026, 7, 16⟩ = false ∧
     geschuetztNachModulAm ⟨2026, 3, 15⟩ ⟨2026, 7, 16⟩ = false) ∧
    (geschuetztNachEntbindungAm ⟨2026, 10, 31⟩ ⟨2027, 2, 28⟩ = true ∧
     geschuetztNachModulAm ⟨2026, 10, 31⟩ ⟨2027, 2, 28⟩ = true) ∧
    (geschuetztNachEntbindungAm ⟨2026, 10, 31⟩ ⟨2027, 3, 1⟩ = false ∧
     geschuetztNachModulAm ⟨2026, 10, 31⟩ ⟨2027, 3, 1⟩ = false) := by
  decide +kernel

/-- Marlenes Kündigungsschutz endet am 14. Februar 2027 (Entbindung 14. Oktober 2026): Am 14. Februar
    noch geschützt, am 15. Februar nicht mehr. Nach einer Fehlgeburt am 1. Mai 2026 gilt der Schutz bis
    zum 29. Mai (28 Tage danach), am 30. Mai nicht mehr. -/
theorem schutzende_beispiele :
    geschuetztNachEntbindungAm ⟨2026, 10, 14⟩ ⟨2027, 2, 14⟩ = true ∧
    geschuetztNachEntbindungAm ⟨2026, 10, 14⟩ ⟨2027, 2, 15⟩ = false ∧
    geschuetztNachFehlgeburtAm ⟨2026, 5, 1⟩ ⟨2026, 5, 29⟩ = true ∧
    geschuetztNachFehlgeburtAm ⟨2026, 5, 1⟩ ⟨2026, 5, 30⟩ = false := by
  decide +kernel

/-- Issue #99 (offen): Die andere Lesart (Ende am Vortag des entsprechenden Tages, Analogie zu OGH
    10ObS148/14h) ließe den Schutz einen Tag früher enden als das Modell: Bei Entbindung am 15. 3. 2026 ist der
    15. 7. nach dem Modell noch geschützt, nach dieser Lesart nicht mehr, der 14. 7. in beiden. -/
theorem lesart_vortag_unterschied :
    let b : Datum := ⟨2026, 3, 15⟩
    let vortagLesart (k : Datum) : Bool := Datum.le k (vortag (plusMonate b 4))
    geschuetztNachEntbindungAm b ⟨2026, 7, 15⟩ = true ∧ vortagLesart ⟨2026, 7, 15⟩ = false ∧
    geschuetztNachEntbindungAm b ⟨2026, 7, 14⟩ = true ∧ vortagLesart ⟨2026, 7, 14⟩ = true ∧
    geschuetztNachEntbindungAm b ⟨2026, 7, 16⟩ = false ∧ vortagLesart ⟨2026, 7, 16⟩ = false := by
  decide +kernel

end AustrianLawLean.MSchG.Schutzfristen
