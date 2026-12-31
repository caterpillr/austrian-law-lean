import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020

/-!
# Eisenbahnbuchanlegungsgesetz: Verfahrensfristen bei der Anlegung der Eisenbahnbücher (§§ 19, 22, 23, 25, 35, 36, 42, 43)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gesamtfassung des Eisenbahnbuchanlegungsgesetzes (Gesetzesnummer 10011186), geltende Fassung am
29. Dezember 2026, CC BY 4.0. Das Gesetz ist mit dem Tag seiner Kundmachung wirksam (§ 55 Abs 1; RGBl. Nr. 70/1874;
RIS: seit 2. Juni 1874). Die hier modellierten Bestimmungen stehen im RIS unverändert seit 1874: § 19 `NOR12144001`,
§ 22 `NOR12144004`, § 23 `NOR12144005`, § 25 `NOR12144007`, § 35 `NOR12144017`, § 36 `NOR12144018`, § 42 `NOR12144024`, § 43 `NOR12144025`. Geändert wurden 2002
und 2003 nur § 53, § 55 und § 44 Abs 5 (nicht modelliert).

Zitate (Wortlaut nach dem RIS):
* **§ 19 Abs 1:** „binnen drei Monaten nach Beendigung der Grundeinlösung in dem betreffenden Bezirksgerichtssprengel“
  (Gesuch für Bahnen, die noch nicht im Betrieb stehen); sechs Monate nach Wirksamkeit, wenn die Grundeinlösung schon beendet war.
* **§ 22 Abs 2:** „Die Frist zu dieser Anmeldung ist auf mindestens sechs Wochen und höchstens drei Monate von Tage des Anschlages
  des Edictes zu bestimmen und der Endpunct derselben durch Angabe des Kalendertages zu bezeichnen.“
* **§ 25 Abs 1:** „Die für die Anmeldungen festgesetzt Frist kann nicht erstreckt werden; eine Wiedereinsetzung gegen die
  Versäumung derselben findet nicht statt.“
* **§ 25 Abs 3:** „Eine verspätete Anmeldung ist von Amtswegen zurückzuweisen.“
* **§ 25 Abs 4:** Verständigung „nicht mindestens 14 Tage vor Ablauf der Edictalfrist erfolgte“ (§ 22 Abs 6).
* **§ 35 Abs 1:** „binnen einem Jahre nach diesem Zeitpuncte“ (Bahnen, die bei Wirksamkeit schon im Betrieb stehen).
* **§ 36 Abs 1:** „Binnen drei Monaten nach erfolgter Bestätigung durch die politische Behörde“.
* **§ 42 Abs 1:** „Das Handelsministerium kann die in den §§. 19 und 35 für Gesuche um die Einleitung der Erhebungen zum Zwecke
  der Ermittlung der Eisenbahngrundstücke bestimmten Fristen verlängern“, wenn die Unternehmung sie aus Gründen, die nicht durch
  ihr Verschulden herbeigeführt sind, nicht einhalten kann.
* **§ 43 Abs 2:** „Die Recursfrist beträgt 14 Tage.“
* **§ 23 Abs 1:** „bleiben bei der Aufnahme dieser Grundstücke in das Eisenbahnbuch unberücksichtigt“ (Rechte, die nach dem Tag
  des Anschlags des Edicts erworben werden).

Zählweise (Annahme): Der Tag, an dem das Ereignis fällt, zählt nicht mit (§ 902 Abs 2 ABGB). Eine Monatsfrist endet am Tag
gleicher Zahl des letzten Monats, fehlt er, am letzten Tag dieses Monats (`Datum.plusMonate`); eine Wochen- oder Tagesfrist
endet entsprechend (`Datum.plusTage`).

Verschiebung (Lesart): Ob ein Fristende, das auf einen Samstag, Sonntag, Feiertag oder Karfreitag fällt, auf den nächsten Werktag
rückt, sagt dieses Gesetz nicht. Das Modell rechnet beide Enden (Regel `zpo126`, § 126 Abs 2 ZPO) und lässt die Frage dazwischen
`offen`. Der Endpunkt eines Edicts ist ein vom Gericht bezeichneter Kalendertag; ob er rückt, ist deshalb eine offene Lesart.

Frühjahr 2020 (1. COVID-19-JuBG §§ 1 und 2): Fristen im gerichtlichen Verfahren waren unterbrochen. Die Recursfrist rechnet
das Modell neu ab dem 1. Mai 2020 (`Grundlagen.GerichtsfristFruehjahr2020`). Für die Anmeldefrist eines Edicts wird ein `nein`,
das den Zeitraum berührt, zu `offen`.

## Geltungsbeginn

Das Modell gilt für die Fassung seit der Kundmachung 1874 (RIS-Stand 29. 12. 2026). Die Fristen dieses Gesetzes sind damit
Fristen der Zeit nach 1874; für Verfahren, die vor 1874 liefen, gibt es kein Modell. Die Änderungen von 2002 und 2003 (§ 53, § 55 und § 44 Abs 5)
berühren diese Fristen nicht.

## Rechtsprechung

Abgefragt am 29. Dezember 2026 (RIS): „Eisenbahnbuch“ in der Justiz (21 Treffer), im VwGH (37 Treffer), „Eisenbahneinlage“ (keine
Treffer), ‚Eisenbahnbuchanlegungsgesetz‘ (OGH 5 Ob 218/02y, RS0116898 zu § 44 Abs 2 des Gesetzes, nicht modelliert), „Frist“ mit
„Eisenbahnbuch“ (keine Frist des Gesetzes betroffen), „Anmeldung“ mit „Eisenbahngrundstücke“ (kein Treffer zum Gesetz). Zu den
Fristen der §§ 19, 22, 25, 36, 42 und 43 gibt es keinen Treffer. Die Abfrage ist nur mit den gespeicherten Seiten geprüft (rund
die Hälfte der Treffer). Dieses Modul zitiert keinen Rechtssatz.

## Befunde

* Die Anmeldefrist (§ 22 Abs 2) ist ein Endpunkt, den das Gericht im Edict angibt: Vor dem Endpunkt rechtzeitig, unabhängig von
  einer Verschiebung (`anmeldung_vor_endpunkt_ja`).
* Fällt der Endpunkt eines Edicts auf einen Samstag, Sonntag oder Feiertag, steht die Anmeldung zwischen dem Kalendertag und dem
  verschobenen Tag offen; danach ist sie `nein` (`anmeldungRechtzeitig`). Die Verständigung wird mit beiden Enden gerechnet.
* Ein Widerspruch gilt nur dann als angemeldet, wenn die Verständigung zu spät kam, keine Zustimmung vorliegt und der Berechtigte
  nach § 22 Abs 6 zu verständigen war (`widerspruch_ja_nur_bei_spaeter_verstaendigung`).
* Die Verlängerung nach § 42 betrifft nach dem Wortlaut nur die Gesuchsfristen der §§ 19 und 35; für die Anmeldefrist
  (§ 25 Abs 1) gibt es keinen Weg zur Erstreckung (`verlaengerbar`).

## Nicht modelliert

* §§ 1 bis 18, darunter die Fristen des § 12 (drei Monate) und des § 16 Abs 2 (Edictalfrist drei Monate).
* § 23 Abs 2.
* § 19 Abs 2 bis 3 (Beilagen zum Gesuch), § 20 (Lasten, die nicht eingetragen werden: Zustimmung der Berechtigten oder Aufforderung),
  § 21 (Prüfung durch das Bezirksgericht), § 22 Abs 1, 3 bis 6 (Mängel, Inhalt und Kundmachung des Edicts) außer dem Endpunkt, § 24
  (Aufbewahrung des Gesuchs), § 25 Abs 2 (Form der Anmeldung).
* § 26 (Vernehmung der Beteiligten nach einer rechtzeitigen Anmeldung, Einigung), §§ 27 bis 30 (Besitzstreit, Widerspruch gegen die
  lastenfreie Übertragung, Geltendmachung anderer Ansprüche: „kann“ und Bedingungen, nicht gerechnet), § 31 (Abschreibung nach Ablauf
  der Edictalfrist: vom Amts wegen, bei angemeldetem Anspruch erst nach Einigung oder Entscheidung), § 32 (Verständigung der Beteiligten),
  § 33 (Eintragung nach Beseitigung der Hindernisse), § 34 (Prüfung durch das Gericht und Urkundensammlung), § 39 (Ansprüche aus einer
  zur Aufnahme nicht geeigneten Last, Sicherheitsleistung bei Anerkennung).
* § 36 Abs 2 und § 37 (Edict nur mit der Richtung der Bahn; weiteres Verfahren), § 38 (Besitzstand an Ort und Stelle), § 40
  (nachträgliche Erwerbungen), § 41 (Umwandlung der vorläufigen Einlage), § 42 Abs 2 (Verlängerung bei Grundbuchanlegung).
* §§ 44 bis 52 (Veränderung, Löschung, Rang der Lasten, Prioritätsobligationen, Pfandrechte bei Sequestration).
* § 53 (Überwachung durch den Regierungskommissär, Ordnungsbußen).
* § 54 (Gebührenfreiheit) und § 55 Abs 2 bis 3 (Vollzug, Übergang 2003), Art 96 (Inkrafttreten 2002).

Keine Rechtsauskunft. Siehe README.

Stellen ohne Modell:

@nicht-modelliert 10011186/p19/abs2, 10011186/p19/abs3, 10011186/p19/abs4: Beilagen zum Gesuch und Form der Urkunden: Unterlagen ohne eigene Frist.
@nicht-modelliert 10011186/p22/abs1, 10011186/p22/abs3, 10011186/p22/abs4, 10011186/p22/abs5, 10011186/p22/abs6: Mängelbehebung, Inhalt, Anschlag und Kundmachung des Edicts, Zustellung der Verständigungen: Verfahren; die Frist steht in Abs 2.
@nicht-modelliert 10011186/p23/abs2, 10011186/p23/abs3: Wirkung der später erworbenen Rechte und Hinweis im Edict: Wirkung im Grundbuch, noch nicht gerechnet.
@nicht-modelliert 10011186/p25/abs2: Anmeldung schriftlich oder mündlich: beide Formen sind zulässig, ohne Wirkung auf die Frist.
@nicht-modelliert 10011186/p35/abs1/satz2, 10011186/p35/abs2: Vorlage an die politische Behörde und deren Prüfung: keine Frist der Unternehmung.
@nicht-modelliert 10011186/p36/abs1/satz2, 10011186/p36/abs2, 10011186/p36/abs3: Erhebungen nach § 18, Edict nur mit der Richtung der Bahn und Verlautbarung: Verfahren des Gerichts.
@nicht-modelliert 10011186/p42/abs2: Verlängerung in Sprengeln mit neuer Grundbuchsanlegung: noch nicht gerechnet.
@nicht-modelliert 10011186/p43/abs1, 10011186/p43/abs3: Zulässigkeit des Recurses und sinngemäße Anwendung des Außerstreitverfahrens: die Frist steht in Abs 2.
@nicht-modelliert 10011186/p55/abs2, 10011186/p55/abs3: Vollziehungsklausel und Übergang zu § 44 Abs 5.

-/
-- Modultabelle: §§ 19, 22, 23, 25, 35, 36, 42, 43 Eisenbahnbuchanlegungsgesetz (Verfahrensfristen, Anmeldung, Widerspruch) | `anmeldung_vor_endpunkt_ja`, `widerspruch_ja_nur_bei_spaeter_verstaendigung`

namespace AustrianLawLean.EisbuchG.Verfahren

open AustrianLawLean.Grundlagen

/-- Das Ende einer Frist mit dem rechnerischen letzten Tag `t`. Der frühere Tag ist `t` selbst (keine Verschiebung), der spätere das
    nach § 126 Abs 2 ZPO verschobene Ende (Regel `zpo126` im Kalender mit offener Karfreitagsnotifikation). Ohne gesetzliche
    Festlegung der Verschiebung (Lesart in der Kopfzeile) steht die Frist zwischen beiden Tagen. -/
def ende (t : Datum) : Fristende.Ende :=
  Fristende.Ende.aus t.toTag (Fristende.Regel.zpo126.ende (Fristende.argKalender .offen) t.toTag).spaet

/-- Wirksamkeit des Gesetzes: Tag der Kundmachung (§ 55 Abs 1), RIS seit 2. Juni 1874.

    @key 10011186/p55/abs1 -/
def wirksamkeit : Datum := ⟨1874, 6, 2⟩

/-- § 19 Abs 1 erster Satz: Das Gesuch für Bahnen, die noch nicht im Betrieb stehen, drei Monate nach dem Ende der Grundeinlösung
    im Sprengel (`grundeinloesungEnde`).

    @key 10011186/p19/abs1/satz1 -/
def gesuchEnde19 (grundeinloesungEnde : Datum) : Fristende.Ende :=
  if Datum.lt grundeinloesungEnde ⟨1874, 6, 2⟩ then ende (Datum.plusMonate ⟨1874, 6, 2⟩ 6)
  else ende (grundeinloesungEnde.plusMonate 3)

/-- § 19 Abs 1 zweiter Satz: War die Grundeinlösung bei Wirksamkeit schon beendet, sechs Monate nach Wirksamkeit.

    @key 10011186/p19/abs1/satz2 -/
def gesuchEnde19Bereits : Fristende.Ende :=
  ende (wirksamkeit.plusMonate 6)

/-- § 35 Abs 1: Bahnen, die bei Wirksamkeit schon im Betrieb stehen, legen die Verzeichnisse nach § 19 Z 1 und 2 binnen einem Jahr
    nach Wirksamkeit vor.

    @key 10011186/p35/abs1/satz1 -/
def vorlageEnde35 : Fristende.Ende :=
  ende (wirksamkeit.plusJahre 1)

/-- § 36 Abs 1: Das Gesuch um die Erhebungen binnen drei Monaten nach der Bestätigung durch die politische Behörde (`bestaetigt`).

    @key 10011186/p36/abs1/satz1 -/
def gesuchEnde36 (bestaetigt : Datum) : Fristende.Ende :=
  ende (bestaetigt.plusMonate 3)

/-- § 22 Abs 2: Der Endpunkt der Anmeldefrist liegt mindestens sechs Wochen und höchstens drei Monate nach dem Tag des Anschlags des
    Edicts (`anschlag`). `ja`: der Endpunct ist zulässig; `nein`: das Edict verletzt die Spanne.

    @key 10011186/p22/abs2 -/
def edictFristZulaessig (anschlag endpunkt : Datum) : Wertung.Wertung :=
  Wertung.Wertung.ofBool (Datum.le (anschlag.plusTage 42) endpunkt && Datum.le endpunkt (anschlag.plusMonate 3))

/-- § 22 Abs 2 mit § 25 Abs 1 und 3, ohne die Unterbrechung von 2020: Eine Anmeldung am Tag `angemeldet` ist `ja`, wenn sie bis zum Endpunkt
    einlangt, sonst `nein`; dazwischen `offen`, soweit die Verschiebung des Endpunkts offen ist (`ende`). Eine Erstreckung oder
    Wiedereinsetzung gibt es nicht. -/
def anmeldungRechtzeitigOhneHemmung (endpunkt angemeldet : Datum) : Wertung.Wertung :=
  (ende endpunkt).rechtzeitig angemeldet.toTag

/-- Die Anmeldung nach § 22 Abs 2 mit § 25 Abs 1 und 3 (`anmeldungRechtzeitigOhneHemmung`). Ein Edict, dessen Frist (`anschlag` bis
    `endpunkt`) den Zeitraum vom 22. März bis 30. April 2020 berührt, war nach dem COVID-19-Recht unterbrochen (1. COVID-19-JuBG §§ 1
    und 2, siehe Kopf). Dort wird ein `nein` zu `offen`, weil der
    verlängerte Endpunkt nicht gerechnet ist.

    @key 10011186/p25/abs1, 10011186/p25/abs3 -/
def anmeldungRechtzeitig (anschlag endpunkt angemeldet : Datum) : Wertung.Wertung :=
  let beruehrt := Datum.le anschlag ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ endpunkt
  if beruehrt && anmeldungRechtzeitigOhneHemmung endpunkt angemeldet = .nein then .offen
  else anmeldungRechtzeitigOhneHemmung endpunkt angemeldet

/-- § 25 Abs 4 mit § 22 Abs 6: Die Verständigung muss mindestens 14 Tage vor Ablauf der Edictalfrist erfolgen. Der Ablauf ist
    `ende endpunkt`: zwischen dem Kalendertag und seiner möglichen Verschiebung. Rückwärts gerechnet ist der späteste Tag 14 Tage vor
    dem Ablauf; fällt er auf einen Sonntag oder Feiertag, ist der frühere Werktag die andere Lesart (`vorangehenderWerktag`,
    § 903 Satz 3 ABGB spiegelbildlich). `ja`: rechtzeitig nach allen Lesarten, `nein`: zu spät nach allen, sonst `offen`. Ein Berechtigter,
    der nie verständigt wurde, ist mit einem Tag nach dem Ablauf einzugeben.

    @key 10011186/p25/abs4 -/
def verstaendigungRechtzeitig (endpunkt verstaendigt : Datum) : Wertung.Wertung :=
  let e := ende endpunkt
  let lo := Fristende.vorangehenderWerktag (Fristende.argKalender .offen) (e.frueh - 14)
  let hi := e.spaet - 14
  (Fristende.Ende.aus lo hi).rechtzeitig verstaendigt.toTag

/-- § 25 Abs 4 mit § 22 Abs 6: Wer nicht rechtzeitig verständigt wurde (`verstaendigungRechtzeitig`), gilt so, als hätte er Widerspruch
    angemeldet, außer er hat zugestimmt (`zustimmung`). Die Regel betrifft nur Berechtigte, deren Erklärung nach § 20 einzuholen ist
    (`verpflichtet`, § 22 Abs 6), und nach dem Wortlaut nur das Gesuchsverfahren nach § 19: Für Bahnen im Betrieb verweist § 37 auf
    §§ 24 und 25 Abs 1 bis 3, also nicht auf Abs 4 (dann `verpflichtet` = `nein`). `ja`: der Widerspruch gilt als angemeldet;
    `nein`: rechtzeitig verständigt, zugestimmt oder nicht verpflichtet; sonst `offen`.

    @key 10011186/p25/abs4 -/
def widerspruchFiktiv (endpunkt verstaendigt : Datum) (zustimmung verpflichtet : Wertung.Wertung) : Wertung.Wertung :=
  Wertung.Wertung.und verpflichtet
    (Wertung.Wertung.und (Wertung.Wertung.nicht (verstaendigungRechtzeitig endpunkt verstaendigt)) (Wertung.Wertung.nicht zustimmung))

/-- § 23 Abs 1: Ein dingliches Recht, das erst nach dem Tag des Anschlags des Edicts erworben wird, bleibt bei der Aufnahme
    unberücksichtigt. `ja`: der Erwerb liegt nach dem Tag des Anschlags; `nein`: davor; am Tag des Anschlags selbst `offen`, weil der
    Wortlaut („erst an dem Tage … aber nach diesem Tage“) dort nicht eindeutig ist. Vorausgesetzt, nicht geprüft: Das Recht wird
    gegen die Besitzvorgänger der Unternehmung erworben.

    @key 10011186/p23/abs1 -/
def unberuecksichtigt (anschlag erwerb : Datum) : Wertung.Wertung :=
  if Datum.lt anschlag erwerb then .ja
  else if erwerb = anschlag then .offen
  else .nein

/-- § 43 Abs 2: Die Recursfrist beträgt 14 Tage ab der Zustellung (der Tag der Zustellung zählt nicht mit). War die Frist im
    Frühjahr 2020 unterbrochen, beginnt sie mit dem 1. Mai 2020 neu (1. COVID-19-JuBG § 1 Abs 1).

    @key 10011186/p43/abs2 -/
def recursEnde (zugestellt : Datum) : Fristende.Ende :=
  if GerichtsfristFruehjahr2020.unterbrochen zugestellt.toTag (ende (zugestellt.plusTage 14)).spaet then
    ende (Datum.plusTage ⟨2020, 5, 1⟩ 14)
  else ende (zugestellt.plusTage 14)

/-- Zustellung am 20. März 2020: Die Frist läuft ab dem 1. Mai neu und endet am 15. Mai 2020. -/
example : (recursEnde ⟨2020, 3, 20⟩).frueh = Datum.toTag ⟨2020, 5, 15⟩ ∧ (recursEnde ⟨2026, 3, 2⟩).frueh = Datum.toTag ⟨2026, 3, 16⟩ := by
  decide +kernel

/-- Die Fristen dieses Moduls. -/
inductive Frist where
  /-- § 19 Abs 1: Gesuch für Bahnen, die noch nicht im Betrieb stehen. -/
  | gesuch19
  /-- § 35 Abs 1: Vorlage der Verzeichnisse für Bahnen im Betrieb. -/
  | vorlage35
  /-- § 36 Abs 1: Gesuch nach der Bestätigung durch die politische Behörde. -/
  | gesuch36
  /-- § 22 Abs 2 mit § 25 Abs 1: die Anmeldefrist des Edicts. -/
  | anmeldung22
  /-- § 43 Abs 2: die Recursfrist. -/
  | recurs43
  deriving DecidableEq, Repr

/-- Verlängerbarkeit nach dem Wortlaut. § 42 Abs 1 nennt nur die §§ 19 und 35; dort kann das Handelsministerium verlängern, wenn
    die Unternehmung ohne ihr Verschulden nicht einhalten kann (`verschuldenFrei`: `ja` heißt, dieser Grund steht fest). Nach Abs 2
    gibt es einen zweiten Grund (Grundbuchanlegung im Sprengel), der ohne Verschulden auskommt; darum ist der Fall `nein` nur `offen`. Für die Anmeldefrist schließt § 25 Abs 1 eine Erstreckung aus (`nein`). Für § 36 und die
    Recursfrist nennt der Wortlaut nichts: `offen`.

    @key 10011186/p42/abs1 -/
def verlaengerbar : Frist → Wertung.Wertung → Wertung.Wertung
  | .gesuch19, verschuldenFrei => Wertung.Wertung.oder verschuldenFrei .offen
  | .vorlage35, verschuldenFrei => Wertung.Wertung.oder verschuldenFrei .offen
  | .gesuch36, _ => .offen
  | .anmeldung22, _ => .nein
  | .recurs43, _ => .offen

/-! ## Beispiele und Sätze -/

/-- Ein Edict, angeschlagen am 2. März 2026, mit Endpunkt am 13. April 2026 (42 Tage). -/
def beispielAnschlag : Datum := ⟨2026, 3, 2⟩

/-- Die Anmeldung kommt am Endpunkt selbst oder davor an: rechtzeitig, ohne Rücksicht auf eine Verschiebung. -/
theorem anmeldung_vor_endpunkt_ja (endpunkt angemeldet : Datum)
    (h : angemeldet.toTag ≤ endpunkt.toTag) :
    anmeldungRechtzeitigOhneHemmung endpunkt angemeldet = .ja := by
  unfold anmeldungRechtzeitigOhneHemmung
  apply Fristende.rechtzeitig_ja_wenn_le_frueh
  unfold ende
  rw [Fristende.aus_frueh]
  exact h

/-- Ein Widerspruch gilt nur als angemeldet, wenn die Verständigung zu spät kam, keine Zustimmung vorliegt und der Berechtigte zu
    verständigen war. -/
theorem widerspruch_ja_nur_bei_spaeter_verstaendigung (endpunkt verstaendigt : Datum) (z v : Wertung.Wertung)
    (h : widerspruchFiktiv endpunkt verstaendigt z v = .ja) :
    verstaendigungRechtzeitig endpunkt verstaendigt = .nein ∧ z = .nein ∧ v = .ja := by
  unfold widerspruchFiktiv at h
  cases hr : verstaendigungRechtzeitig endpunkt verstaendigt <;> cases z <;> cases v <;>
    simp_all [Wertung.Wertung.und, Wertung.Wertung.nicht]

/-- Zustimmung schließt den Widerspruch aus, egal wann die Verständigung kam. -/
theorem widerspruch_nein_bei_zustimmung (endpunkt verstaendigt : Datum) (v : Wertung.Wertung) :
    widerspruchFiktiv endpunkt verstaendigt .ja v = .nein := by
  unfold widerspruchFiktiv
  cases hr : verstaendigungRechtzeitig endpunkt verstaendigt <;> cases v <;> rfl

example : edictFristZulaessig beispielAnschlag ((beispielAnschlag.plusTage 42)) = .ja := by decide +kernel

example : edictFristZulaessig beispielAnschlag ((beispielAnschlag.plusTage 41)) = .nein := by decide +kernel

example : edictFristZulaessig beispielAnschlag ((beispielAnschlag.plusMonate 3)) = .ja := by decide +kernel

example : edictFristZulaessig beispielAnschlag ((beispielAnschlag.plusMonate 3).plusTage 1) = .nein := by decide +kernel

example : widerspruchFiktiv ⟨2026, 4, 13⟩ ⟨2026, 3, 30⟩ .nein .ja = .nein := by decide +kernel

example : verstaendigungRechtzeitig ⟨2026, 4, 13⟩ ⟨2026, 3, 30⟩ = .ja := by decide +kernel

example : widerspruchFiktiv ⟨2026, 4, 13⟩ ⟨2026, 4, 1⟩ .nein .ja = .ja := by decide +kernel

example : widerspruchFiktiv ⟨2026, 4, 13⟩ ⟨2026, 4, 1⟩ .nein .nein = .nein := by decide +kernel

example : widerspruchFiktiv ⟨2026, 4, 13⟩ ⟨2026, 4, 1⟩ .offen .ja = .offen := by decide +kernel

example : unberuecksichtigt ⟨2026, 3, 2⟩ ⟨2026, 3, 3⟩ = .ja ∧ unberuecksichtigt ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = .offen := by decide +kernel

example : verlaengerbar .anmeldung22 .ja = .nein := rfl

example : verlaengerbar .gesuch19 .nein = .offen := rfl

example : verlaengerbar .gesuch36 .ja = .offen := rfl

example : (gesuchEnde19 ⟨1873, 1, 1⟩).frueh = gesuchEnde19Bereits.frueh ∧
    (gesuchEnde19 ⟨1880, 1, 15⟩).frueh = Datum.toTag ⟨1880, 4, 15⟩ := by decide +kernel
example : vorlageEnde35.frueh = Datum.toTag ⟨1875, 6, 2⟩ ∧
    (gesuchEnde36 ⟨1880, 1, 15⟩).frueh = Datum.toTag ⟨1880, 4, 15⟩ := by decide +kernel
example : anmeldungRechtzeitig ⟨2020, 3, 2⟩ ⟨2020, 4, 15⟩ ⟨2020, 4, 20⟩ = .offen := by decide +kernel

end AustrianLawLean.EisbuchG.Verfahren
