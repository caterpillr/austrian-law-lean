import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Gemeinde-Vertragsbedienstetengesetz 2012 Tirol (G-VBG 2012): Überstunden (§ 29)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Tiroler Gemeinde-Vertragsbedienstetengesetz 2012 (Gesetzesnummer 20000488), Abfrage vom 27. Dezember 2026. Gilt für
Gemeinden außer der Stadt Innsbruck und für Gemeindeverbände. Vertraglich Günstigeres (§ 101) ist nicht modelliert.

**§ 29 G-VBG (LTI40047118, in Kraft seit 1. Jänner 2022).** Abs 1: Dienststunden ohne Anordnung sind Überstunden gleichzuhalten,
„wenn“ der Befugte nicht erreichbar war (lit a), die Leistung zur Abwehr eines Schadens „unverzüglich notwendig war“ (lit b), die
Notwendigkeit nicht auf vermeidbare Umstände zurückgeht (lit c) „und“ der Bedienstete „diese Überstunden spätestens innerhalb einer
Woche nach der Leistung schriftlich meldet“ (lit d); bei unverschuldeter Verhinderung „verlängert sie sich um die Dauer der
Verhinderung“. Abs 2: Ausgleich „im Verhältnis 1:1,5 in Freizeit“, Abgeltung oder 1:1 Freizeit und zusätzliche Abgeltung. Abs 3:
Mitteilung „bis zum Ende des auf die Leistung der Überstunden folgenden Monats“. Abs 4: „Überstunden an Sonn- und Feiertagen sind
nicht durch Freizeit auszugleichen.“ Abs 5: Freizeitausgleich „bis zum Ende des sechsten auf die Leistung der Überstunden folgenden
Monats zulässig“. Abs 8: Ärzte an Krankenanstalten: an Samstagen, Sonn- und Feiertagen und in der Nachtzeit (22 bis 6 Uhr) Faktor 2,
sonst 1,5; bei Dienststellenbereitschaft um 0,5, bei Rufbereitschaft um 0,25 weniger. Abs 9: Nicht Vollbeschäftigte bis zur
Monatsdienstzeit eines Vollbeschäftigten: 1,75 und 1,25. Abs 10: „Überstunden, die am Ende eines Kalendermonats die Zahl 80
überschreiten, sind jedenfalls abzugelten.“

**§ 119 G-VBG** (LTI40047126, seit 1. Jänner 2022; Schema Gesundheit und Sozialbetreuung, §§ 115 ff): Für Ärzte an Krankenanstalten mit
Überstundenzuschlagspauschale gelten § 29 Abs 2, 4, 5, 6, 7 und 9 nicht; „Faktor 1“, in der Rufbereitschaft „0,75“.
Ärzte nach § 29 Abs 7 sind von den Abs 2, 4, 5 und 6 ausgenommen.

**Frühere Fassung (LTI40033569):** ohne Abs 6 lit c und ohne die Regeln für Ärzte; nicht modelliert.

## Geltungsbeginn

Die Funktionen nehmen den Tag der Leistung als `stichtag` und geben vor dem 1. Jänner 2022 `none`. Übergang: Art. II Abs 1 LGBl.
Nr. 11/2022 (Neuberechnung für 2018 bis 2021) ist nicht modelliert.

## Lesarten

* **Zusammen:** lit a bis d gelten nebeneinander (der Text verbindet c und d mit „und“).
* **Eine Woche:** sieben Tage nach der Leistung; das Ende verschiebt sich nach § 903 ABGB oder Art 5 EuFrÜb
  (`Regel.zivilrecht`), bei offenem Karfreitag bleibt die Spanne offen. Die Verlängerung um die Verhinderung ist in Tagen an das
  rechnerische Ende angehängt, erst dann wird verschoben.
* **80 Stunden (Abs 10):** Gezählt werden die nach Abs 8 und 9 bewerteten (gewichteten) Stunden, nicht die geleisteten.
* **Abs 9:** Der Text verweist für nicht Vollbeschäftigte „nach Abs. 8 erster Satz“ auf „Abs. 9 erster Satz“, also auf sich selbst.
  Ursache: LGBl. Tirol Nr. 11/2022 hat Abs 4 aufgehoben, die bisherigen Abs 5 bis 11 zu Abs 4 bis 10 umbezeichnet und Verweise in den
  neuen Abs 8 und 10 angepasst, im neuen Abs 9 nicht. Gemeint sind demnach Abs 7 erster Satz (Ärzte) und Abs 8 erster Satz (Faktoren).
  Ebenso in Abs 10 lit b („Abs. 8 erster Satz“ statt Abs 7). Die Faktoren 1,75 und 1,25 stehen im Text und werden gerechnet.
* **Bereitschaft bei nicht Vollbeschäftigten:** Die Minderung um 0,5 und 0,25 steht in Abs 8. Ob sie auch für die Faktoren des
  Abs 9 gilt, sagt der Text nicht: `faktor` gibt dort `none`.
* **Pauschale in Dienststellenbereitschaft (§ 119):** § 119 Abs 2 ändert nur Abs 8 erster Satz und schließt Abs 8 zweiter Satz
  nicht ausdrücklich aus. `faktor` gibt 100 ohne weitere Minderung (Lesart: § 119 Abs 1 zählt diese Zeiten schon im Verhältnis
  1:0,5); die Gegenlesart ergäbe 50.

## Rechtsprechung

Suche in den Entscheidungstexten der Justiz (RIS, 27. 12. 2026): ‚Gemeinde-Vertragsbedienstetengesetz 2012 Tirol Überstunden‘
0 Treffer.

## Befunde

* **Meldung über die Wochenfrist (`meldung_wochenende`):** Beispiel: Für eine Leistung am Sonntag, dem 1. März 2026, ist die
  Meldung am Montag, dem 9. März, noch rechtzeitig.
* **Sonntagsstunden nie in Freizeit (`sonntag_nie_freizeit`):** Für Nicht-Ärzte schließt Abs 4 Zeitausgleich 1:1,5 und 1:1 für
  Überstunden an Sonn- und Feiertagen aus; es bleibt die Abgeltung.

## Nicht modelliert

* § 29 Abs 1 erster Satz (angeordnete Überstunden, keine Voraussetzung), Abs 7 Satz 1
  (welche Teile der Bereitschaft Dienst sind).
* § 29 Abs 4 Satz 1 (Reihenfolge des Ausgleichs), § 109 (Überstundenvergütung in der Kinderbetreuung), § 30 (Bereitschaft und Journaldienst), § 53 (Höhe der Überstundenvergütung).
-/

-- Modultabelle: § 29 G-VBG 2012 (Tirol) | `meldung_wochenende`, `sonntag_nie_freizeit`, `abzugelten_grenze`

namespace AustrianLawLean.TirGVBG.Mehrleistung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- Erster Tag der geltenden Fassung des § 29. -/
def fassung29 : Datum := ⟨2022, 1, 1⟩

/-- § 29 Abs 1 lit d: die Meldung `meldung` (Tag) für Überstunden vom `leistung`, Verhinderung ohne Verschulden um
`verhinderungTage`. `ja` rechtzeitig, `nein` verspätet, `offen` zwischen den Lesarten zum Karfreitag. `none` vor 2022.
@key 20000488/p29/abs1/litd -/
def meldungRechtzeitig (leistung meldung : Datum) (verhinderungTage : Nat) (k : Fristkalender := argKalender) :
    Option Wertung :=
  if Datum.lt leistung fassung29 then none
  else some ((Regel.ende Regel.zivilrecht k (leistung.toTag + 7 + verhinderungTage)).rechtzeitig meldung.toTag)

/-- Die Merkmale des § 29 Abs 1 für Stunden ohne Anordnung. -/
structure Ungeplant where
  /-- Gleitende Dienstzeit (dann gilt Satz 2 nicht). -/
  gleitzeit : Bool
  /-- lit a: Befugter nicht erreichbar. -/
  nichtErreichbar : Wertung := .offen
  /-- lit b: unverzüglich notwendig zur Abwehr eines Schadens. -/
  unverzueglich : Wertung := .offen
  /-- lit c: nicht auf vermeidbare Umstände zurückzuführen. -/
  unvermeidbar : Wertung := .offen

/-- § 29 Abs 1 Satz 2: Sind die Stunden ohne Anordnung Überstunden gleichzuhalten? `gemeldet` ist `meldungRechtzeitig`.
@key 20000488/p29/abs1 -/
def gleichgehalten (u : Ungeplant) (gemeldet : Wertung) : Wertung :=
  if u.gleitzeit then .nein
  else Wertung.und u.nichtErreichbar (Wertung.und u.unverzueglich (Wertung.und u.unvermeidbar gemeldet))

/-- § 29 Abs 2: die Abgeltungsarten. -/
inductive Ausgleich where
  | freizeit15
  | abgeltung
  | freizeit1Abgeltung
  deriving DecidableEq, Repr

/-- Ärztinnen und Ärzte: § 29 Abs 7 (an Krankenanstalten), § 119 (mit Überstundenzuschlagspauschale nach § 135, Schema
Gesundheit und Sozialbetreuung). -/
inductive Arzt where
  | keiner
  | krankenanstalt
  | mitPauschale
  deriving DecidableEq, Repr

/-- § 29 Abs 2 mit Abs 4 Satz 2: Ist die Art für diese Überstunde möglich? Sonn- und Feiertagsstunden sind nicht durch Freizeit
auszugleichen; die dritte Art gleicht auch durch Freizeit aus. Für Ärzte an Krankenanstalten gelten Abs 2 und 4 nicht (Abs 7,
§ 119 Abs 1): `none`. `none` auch vor 2022.
@key 20000488/p29/abs2
@key 20000488/p29/abs4/satz2
@key 20000488/p29/abs7/satz4
@key 20000488/p119/abs1/satz3 -/
def artMoeglich (stichtag : Datum) (arzt : Arzt) (sonnOderFeiertag : Bool) (art : Ausgleich) : Option Bool :=
  if Datum.lt stichtag fassung29 ∨ arzt ≠ .keiner then none
  else some (match art with
    | .abgeltung => true
    | .freizeit15 | .freizeit1Abgeltung => !sonnOderFeiertag)

/-- § 29 Abs 2 lit a: Freizeit in Minuten für `minuten` Überstunden im Verhältnis 1:1,5. -/
def freizeit15Minuten (minuten : Nat) : Nat := minuten * 3 / 2

/-- § 29 Abs 3 Satz 1: Kommt die Mitteilung der Abgeltungsart für Überstunden vom `leistung` am `mitteilung` rechtzeitig, also bis
zum Ende des folgenden Monats? `erstrecktBis`: mit Zustimmung erstrecktes Fristende (Satz 2), sonst `none`. Das gesetzliche
Ende verschiebt sich wie bei `meldungRechtzeitig` (Lesart). `none` vor 2022. Für Ärzte tritt die
Abgeltungsart nach Abs 10 an die Stelle (Abs 7 Satz 4), die Frist bleibt.
@key 20000488/p29/abs3 -/
def mitteilungRechtzeitig (leistung mitteilung : Datum) (erstrecktBis : Option Datum) (k : Fristkalender := argKalender) : Option Wertung :=
  if Datum.lt leistung fassung29 then none
  else
    let ende := Datum.vortag (Datum.plusMonate ⟨leistung.jahr, leistung.monat, 1⟩ 2)
    if erstrecktBis.any (Datum.le mitteilung) then some .ja
    else some ((Regel.ende Regel.zivilrecht k ende.toTag).rechtzeitig mitteilung.toTag)

/-- § 29 Abs 5 Satz 1: Ist Freizeitausgleich für Überstunden vom `leistung` am Tag `ausgleich` noch zulässig (bis zum Ende des
sechsten folgenden Monats oder bis zum erstreckten Ende `erstrecktBis`, Satz 2)? `none` vor 2022, für Ärzte, für die Abs 5 nicht gilt,
und für einen Ausgleich vor der Leistung (unmögliche Eingabe).
@key 20000488/p29/abs5
@nicht-modelliert 20000488/p29/abs4/satz1: Reihenfolge des Ausgleichs ohne genannte Rechtsfolge. -/
def ausgleichZulaessig (leistung ausgleich : Datum) (arzt : Arzt) (erstrecktBis : Option Datum) : Option Bool :=
  if Datum.lt leistung fassung29 ∨ arzt ≠ .keiner ∨ Datum.lt ausgleich leistung then none
  else some (Datum.le ausgleich (Datum.vortag (Datum.plusMonate ⟨leistung.jahr, leistung.monat, 1⟩ 7)) ||
    erstrecktBis.any (Datum.le ausgleich))

/-- § 29 Abs 6: Minuten, die jedenfalls keine Überstunden sind und ausschließlich 1:1 in Freizeit ausgeglichen werden: angestrebte
Einarbeitung (lit a), Gleitzeitguthaben bis zur übertragbaren Höhe (lit b), Schicht- und Wechseldienstguthaben (lit c). `none` vor
2022 und für Ärzte, für die Abs 6 nicht gilt.
@key 20000488/p29/abs6 -/
def nurEinsZuEins (stichtag : Datum) (arzt : Arzt) (einarbeitung gleitGuthaben uebertragbar schicht : Nat) : Option Nat :=
  if Datum.lt stichtag fassung29 ∨ arzt ≠ .keiner then none
  else some (einarbeitung + min gleitGuthaben uebertragbar + schicht)

/-- § 29 Abs 7 Satz 2: Minuten einer Dienststellenbereitschaft, die jedenfalls als Überstunden gelten: bei 16 Stunden die ersten
4,5 und die letzten 1,5, bei 24 Stunden die ersten 8. Nur für Ärzte nach Abs 7 (nicht mit Pauschale, § 119 Abs 1). Zu anderen
Längen sagt der Satz nichts (`none`); ebenso vor 2022.
@key 20000488/p29/abs7/satz2
@nicht-modelliert 20000488/p29/abs7/satz1: Welche weiteren Teile der Bereitschaft Dienst sind, hängt an der Tätigkeitspflicht im
Einzelfall. -/
def bereitschaftJedenfalls (stichtag : Datum) (arzt : Arzt) (stunden : Nat) : Option Nat :=
  if Datum.lt stichtag fassung29 ∨ arzt ≠ .krankenanstalt then none
  else if stunden = 16 then some 360
  else if stunden = 24 then some 480
  else none

/-- § 29 Abs 7 Satz 3 und § 119 Abs 1 Satz 2: über die Monatsdienstzeit hinaus vorgeschriebene Minuten gelten als Überstunden.
`none` für Nicht-Ärzte und vor 2022.
@key 20000488/p29/abs7/satz3
@key 20000488/p119/abs1/satz2 -/
def ueberMonatsdienstzeit (stichtag : Datum) (arzt : Arzt) (vorgeschrieben monatsdienstzeit : Nat) : Option Nat :=
  if Datum.lt stichtag fassung29 ∨ arzt = .keiner then none
  else some (vorgeschrieben - monatsdienstzeit)

/-- § 119 Abs 1 Satz 1: Bei Ärzten mit Überstundenzuschlagspauschale gilt die Dienststellenbereitschaft im Verhältnis 1:0,5 als
Überstunden, ob sie tätig sein müssen oder nicht. `none` vor 2022 und für alle ohne Pauschale (§ 119 gilt nur für diese).
@key 20000488/p119/abs1/satz1 -/
def pauschaleBereitschaft (stichtag : Datum) (arzt : Arzt) (minuten : Nat) : Option Nat :=
  if Datum.lt stichtag fassung29 ∨ arzt ≠ .mitPauschale then none else some (minuten / 2)

/-- § 119 Abs 3: zusätzliche Minuten (1:1 in Freizeit) für eine Dienststellenbereitschaft von 24 Stunden, die an einem Samstag,
Sonn- oder Feiertag beginnt, bei Ärzten mit Pauschale. Für andere Längen oder Tage gewährt Abs 3 nichts (0). `none` vor 2022 und für
alle ohne Pauschale.
@key 20000488/p119/abs3 -/
def zusatzMinuten (stichtag : Datum) (arzt : Arzt) (stunden : Nat) (beginntSaSoFei : Bool) : Option Nat :=
  if Datum.lt stichtag fassung29 ∨ arzt ≠ .mitPauschale then none
  else some (if stunden = 24 && beginntSaSoFei then 240 else 0)

/-- § 29 Abs 8 und 9: die Zeit, zu der die Überstunde eines Arztes geleistet wurde. -/
structure Dienst where
  /-- Samstag, Sonn- oder gesetzlicher Feiertag, oder Nachtzeit (22 bis 6 Uhr). -/
  erschwert : Bool
  /-- Nicht vollbeschäftigt, noch bis zur Monatsdienstzeit eines Vollbeschäftigten. -/
  bisVollzeit : Bool
  /-- 0: keine Bereitschaft, 1: Dienststellenbereitschaft, 2: Rufbereitschaft. -/
  bereitschaft : Fin 3

/-- Faktor in Hundertsteln (§ 29 Abs 8 und 9, § 119 Abs 2). `none` für Nicht-Ärzte, vor 2022, für nicht Vollbeschäftigte an
Krankenanstalten in Bereitschaft (Lesart).
@key 20000488/p29/abs8
@key 20000488/p29/abs9
@key 20000488/p119/abs2 -/
def faktor (stichtag : Datum) (arzt : Arzt) (d : Dienst) : Option Nat :=
  if Datum.lt stichtag fassung29 ∨ arzt = .keiner then none
  else if arzt = .mitPauschale then
    some (if d.bereitschaft = 2 then 75 else 100)
  else if d.bisVollzeit then
    if d.bereitschaft = 0 then some (if d.erschwert then 175 else 125) else none
  else
    let grund := if d.erschwert then 200 else 150
    some (grund - (if d.bereitschaft = 1 then 50 else if d.bereitschaft = 2 then 25 else 0))

/-- § 29 Abs 10 letzter Satz (nur die nach Abs 8 und 9 bewerteten Stunden der Ärzte): bewertete Überstunden eines Monats (in Hundertstel-Stunden), die jedenfalls abzugelten sind.
@key 20000488/p29/abs10
@key 20000488/p119/abs1/satz4 -/
def abzugeltendHundertstel (bewertet : Nat) : Nat := bewertet - 8000

/-- Eine Woche nach dem 1. März 2026 (Sonntag, rechnerisches Ende 8. März): Montag, der 9., ist rechtzeitig, der 10. verspätet (ausgewiesen: ein
gerechnetes Beispiel). -/
theorem meldung_wochenende :
    meldungRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 9⟩ 0 = some .ja ∧
      meldungRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 10⟩ 0 = some .nein ∧
      meldungRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 10⟩ 2 = some .ja ∧
      meldungRechtzeitig ⟨2021, 12, 1⟩ ⟨2021, 12, 2⟩ 0 = none := by decide +kernel

/-- Fehlt ein Merkmal feststehend, ist es keine Überstunde, auch wenn die anderen offen sind. -/
theorem ohne_meldung_keine (u : Ungeplant) : gleichgehalten u .nein = .nein := by
  obtain ⟨g, a, b, c⟩ := u
  cases g <;> cases a <;> cases b <;> cases c <;> rfl

theorem gleichgehalten_ja (u : Ungeplant) (m : Wertung) :
    gleichgehalten u m = .ja ↔
      u.gleitzeit = false ∧ u.nichtErreichbar = .ja ∧ u.unverzueglich = .ja ∧ u.unvermeidbar = .ja ∧ m = .ja := by
  obtain ⟨g, a, b, c⟩ := u
  cases g <;> cases a <;> cases b <;> cases c <;> cases m <;> simp [gleichgehalten, Wertung.und]

example : gleichgehalten { gleitzeit := false, nichtErreichbar := .ja, unverzueglich := .ja, unvermeidbar := .ja } .ja = .ja := by
  decide
example : gleichgehalten { gleitzeit := false, nichtErreichbar := .ja } .ja = .offen := by decide
example : gleichgehalten { gleitzeit := true, nichtErreichbar := .ja, unverzueglich := .ja, unvermeidbar := .ja } .ja = .nein := by
  decide

/-- Für Nicht-Ärzte bleibt an Sonn- und Feiertagen nur die Abgeltung; an anderen Tagen sind alle drei Arten möglich (ausgewiesen: folgt
aus der Definition). -/
theorem sonntag_nie_freizeit (s : Datum) (h : Datum.lt s fassung29 = false) (art : Ausgleich) :
    artMoeglich s .keiner true art = some (decide (art = .abgeltung)) ∧ artMoeglich s .keiner false art = some true := by
  cases art <;> simp [artMoeglich, h]

example : artMoeglich ⟨2026, 12, 27⟩ .keiner true .freizeit15 = some false :=
  (sonntag_nie_freizeit _ (by decide) _).1
example : artMoeglich ⟨2026, 12, 27⟩ .krankenanstalt true .freizeit15 = none ∧
    artMoeglich ⟨2021, 12, 26⟩ .keiner true .abgeltung = none := by decide
example : freizeit15Minuten 120 = 180 := by decide
/-- Leistung im Jänner: Mitteilung bis Ende Februar 2026 (ein Samstag, also noch am Montag, 2. März), Freizeit bis 31. Juli. -/
theorem tir_fristen_ueberstunden :
    mitteilungRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 3, 2⟩ none = some .ja ∧
      mitteilungRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 3, 3⟩ none = some .nein ∧
      mitteilungRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 3, 3⟩ (some ⟨2026, 3, 31⟩) = some .ja ∧
      mitteilungRechtzeitig ⟨2021, 1, 15⟩ ⟨2021, 2, 1⟩ none = none ∧
      ausgleichZulaessig ⟨2026, 1, 15⟩ ⟨2026, 7, 31⟩ .keiner none = some true ∧
      ausgleichZulaessig ⟨2026, 1, 15⟩ ⟨2026, 8, 1⟩ .keiner none = some false ∧
      ausgleichZulaessig ⟨2026, 1, 15⟩ ⟨2026, 8, 1⟩ .keiner (some ⟨2026, 9, 30⟩) = some true ∧
      ausgleichZulaessig ⟨2026, 7, 1⟩ ⟨2027, 1, 31⟩ .keiner none = some true ∧
      ausgleichZulaessig ⟨2026, 1, 15⟩ ⟨2026, 2, 1⟩ .krankenanstalt none = none ∧
      ausgleichZulaessig ⟨2026, 1, 15⟩ ⟨2026, 1, 15⟩ .keiner none = some true ∧
      ausgleichZulaessig ⟨2026, 1, 15⟩ ⟨2026, 1, 14⟩ .keiner none = none := by decide +kernel

theorem tir_bereitschaft_und_guthaben :
    bereitschaftJedenfalls ⟨2026, 1, 1⟩ .krankenanstalt 16 = some 360 ∧
      bereitschaftJedenfalls ⟨2026, 1, 1⟩ .krankenanstalt 24 = some 480 ∧
      bereitschaftJedenfalls ⟨2026, 1, 1⟩ .krankenanstalt 12 = none ∧ bereitschaftJedenfalls ⟨2026, 1, 1⟩ .mitPauschale 16 = none ∧ pauschaleBereitschaft ⟨2026, 1, 1⟩ .mitPauschale 960 = some 480 ∧
      pauschaleBereitschaft ⟨2026, 1, 1⟩ .krankenanstalt 960 = none ∧
      zusatzMinuten ⟨2026, 1, 1⟩ .mitPauschale 24 true = some 240 ∧ zusatzMinuten ⟨2026, 1, 1⟩ .mitPauschale 24 false = some 0 ∧
      zusatzMinuten ⟨2026, 1, 1⟩ .mitPauschale 16 true = some 0 ∧ zusatzMinuten ⟨2026, 1, 1⟩ .keiner 24 true = none ∧ ueberMonatsdienstzeit ⟨2026, 1, 1⟩ .krankenanstalt 10500 10380 = some 120 ∧
      ueberMonatsdienstzeit ⟨2026, 1, 1⟩ .keiner 10500 10380 = none ∧
      nurEinsZuEins ⟨2026, 1, 1⟩ .keiner 60 900 600 30 = some 690 ∧ nurEinsZuEins ⟨2026, 1, 1⟩ .mitPauschale 60 0 0 0 = none := by
  decide

/-- Faktoren der Ärzte: die Grundwerte, die Minderung in Bereitschaft und die Werte mit Pauschale. -/
theorem tir_arzt_faktoren :
    faktor ⟨2026, 1, 1⟩ .krankenanstalt ⟨true, false, 0⟩ = some 200 ∧
      faktor ⟨2026, 1, 1⟩ .krankenanstalt ⟨false, false, 0⟩ = some 150 ∧
      faktor ⟨2026, 1, 1⟩ .krankenanstalt ⟨true, false, 1⟩ = some 150 ∧
      faktor ⟨2026, 1, 1⟩ .krankenanstalt ⟨false, false, 2⟩ = some 125 ∧
      faktor ⟨2026, 1, 1⟩ .krankenanstalt ⟨true, true, 0⟩ = some 175 ∧
      faktor ⟨2026, 1, 1⟩ .krankenanstalt ⟨false, true, 0⟩ = some 125 ∧
      faktor ⟨2026, 1, 1⟩ .krankenanstalt ⟨true, true, 1⟩ = none ∧
      faktor ⟨2026, 1, 1⟩ .mitPauschale ⟨true, false, 0⟩ = some 100 ∧
      faktor ⟨2026, 1, 1⟩ .mitPauschale ⟨true, false, 2⟩ = some 75 ∧
      faktor ⟨2026, 1, 1⟩ .keiner ⟨true, false, 0⟩ = none ∧
      faktor ⟨2021, 12, 31⟩ .krankenanstalt ⟨true, false, 0⟩ = none := by decide

/-- Genau 80 bewertete Stunden müssen nicht abgegolten werden, die erste Hundertstelstunde darüber schon (ausgewiesen: Werte der Definition). -/
theorem abzugelten_grenze : abzugeltendHundertstel 8000 = 0 ∧ abzugeltendHundertstel 8001 = 1 := by decide

theorem abzugelten_monoton (a b : Nat) (h : a ≤ b) : abzugeltendHundertstel a ≤ abzugeltendHundertstel b := by
  unfold abzugeltendHundertstel; omega

example : abzugeltendHundertstel 9000 ≤ abzugeltendHundertstel 9500 := abzugelten_monoton 9000 9500 (by omega)

end AustrianLawLean.TirGVBG.Mehrleistung
