import AustrianLawLean.IO.Abschoepfung
import AustrianLawLean.IO.Bekanntmachung
import AustrianLawLean.IO.SanierungsplanNichtigkeit

/-!
# Pflichten im Abschöpfungsverfahren und vorzeitige Einstellung (§§ 210 bis 212 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 210 (`NOR40236991`), § 210a (`NOR40236992`), § 211 (`NOR40118531`), § 212 (`NOR40118532`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: Verurteilungen (§ 201 Abs 1 Z 1) und Berichtstermine (§ 202 Abs 2) in `IO.Abschoepfung`, Rekursfrist von 14 Tagen (§ 260 Abs 1), Folgen einer Bekanntmachung (§ 257 Abs 2) in `IO.Bekanntmachung`, Existenzminimum (§§ 290 ff EO) in `EO.Existenzminimum`.

* **§ 210 Abs 1:** Solange die Abtretung läuft, muss der Schuldner arbeiten oder Arbeit suchen, Erbschaften, Geschenke und Glücksspielgewinne „herauszugeben“, Umzug und neuen Arbeitgeber „unverzüglich“ melden, nichts verheimlichen, Auskunft geben, nur an den Treuhänder zahlen, keinen Gläubiger bevorzugen und „keine neuen Schulden“ eingehen, „die er bei Fälligkeit nicht bezahlen kann“.
* **§ 210 Abs 2:** Selbständige müssen die Gläubiger so stellen, als wären sie angemessen angestellt. Vom Gewinn darf ihnen „nicht mehr verbleiben“ als einem Arbeitnehmer mit diesem Lohn.
* **§ 210a:** Gibt der Schuldner dem Treuhänder keine Auskunft, lädt ihn das Gericht. Kommt er „ohne genügende Entschuldigung“ nicht, stellt es das Verfahren „von Amts wegen“ ein.
* **§ 211:** Sonst stellt das Gericht nur „auf Antrag eines Insolvenzgläubigers“ ein, bei einer Verurteilung oder neuen Schulden (Z 1) oder wenn eine andere Verletzung die Gläubiger schädigt und den Schuldner ein Verschulden trifft (Z 2). Der Antrag geht „nur binnen eines Jahres“, seit der Gläubiger davon weiß.
* **§ 212:** Danach kann ein Insolvenzgläubiger das Insolvenzverfahren wieder aufnehmen lassen, wenn die Kosten gedeckt sind.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 210 4/14, § 210a 2/3, § 211 3/8, § 212 0/0; VwGH und VfGH je 0. Dazu Suche in den Entscheidungstexten. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet. Im Volltext gelesen: 8 Ob 41/12f, 8 Ob 83/19t, 8 Ob 34/23t, 8 Ob 83/23y, 8 Ob 104/23m, 8 Ob 103/24s, 8 Ob 7/26a, OLG Wien 6 R 245/26g.

* **OGH RS0119714** (zur KO, 2005; 8 Ob 136/12a): Die Liste in § 210 ist abschließend. Wer bisher fast nichts zahlen konnte, verletzt allein dadurch keine Pflicht.
* **OGH RS0128695** (zur KO, 2013): Bei einer Vollzeitstelle wird vermutet, dass sie angemessen ist. Teilzeit genügt grundsätzlich nicht, kann aber »durch besondere Gründe«, etwa Kinderbetreuung, gerechtfertigt sein.
* **OGH RS0114732** (zur KO, 2001): Wer in dieser Zeit eine Straftat begeht und deshalb in Haft kommt, verletzt grundsätzlich die Pflicht zu arbeiten. Taten von früher zählen nur, wenn sie in § 211 Abs 1 Z 1 stehen.
* **OGH RS0128506** (2013): Eine angefallene Erbschaft muss der Schuldner schon vor der Einantwortung melden. **8 Ob 104/23m** (2023): Ein geerbtes Haus muss er auch dann herausgeben, wenn er darin wohnt. Wäre das für ihn gesundheitlich gefährlich, könnte das Verschulden fehlen (nebenbei gesagt).
* **OGH RS0122105** (zur KO, 2007): Überweist der Arbeitgeber irrtümlich zu viel, muss der Schuldner es weitergeben, »wenn dies dem Schuldner auffallen musste«.
* **OGH 8 Ob 83/23y** (2023): Ein Darlehen, das der Schuldner nur nach Möglichkeit und Tunlichkeit zurückzahlen muss, ist keine Schuld, die er bei Fälligkeit nicht zahlen kann.
* **OGH RS0114731** (zur KO, 2001, zuletzt 2023): Bescheinigen muss der Gläubiger die Verletzung; solange regelmäßig gezahlt wird, muss er nicht nachforschen. Ob den Schuldner kein Verschulden trifft, erhebt das Gericht von sich aus. In Beisätzen: Es »reicht auch leichte Fahrlässigkeit« (8 Ob 43/07t), und zu bescheinigen ist auch, dass die Gläubiger weniger bekommen (8 Ob 136/12a).
* **OLG Wien 6 R 245/26g** (2026): Wer auf die Aufforderung des Gerichts nicht antwortet, verweigert die Auskunft; dann wird eingestellt, ohne dass es auf die Verletzung noch ankommt. Nebenbei gesagt: »Die Obliegenheitsverletzung indiziert ein Verschulden.« Bleibt es unklar, geht das zulasten des Schuldners.
* **OGH 8 Ob 83/19t** (2019): Bei einer Verurteilung (Z 1) muss der Schuldner nicht vorher vernommen werden. Die Straftat braucht nichts mit der Insolvenz zu tun zu haben.
* **OGH 8 Ob 41/12f, RS0128175** (2012); **8 Ob 7/26a** (2026): Auch die Einstellung nach § 210a wird in der Insolvenzdatei bekannt gemacht. Ab da läuft die Rekursfrist, egal wann der Brief kommt. Anders noch LG Feldkirch RFE0000139 (zur KO, 2005).
* **OGH 8 Ob 34/23t, RS0134593** (2023), zum Verkauf einer Erbschaft: siehe `IO.AbschoepfungTreuhaender`.

**Materialien** (Auslegungshilfe): ErläutRV 950 BlgNR XXVII. GP: Bei Selbständigen bestimmt der Treuhänder einen vorläufigen Betrag, weil er sich nicht ausrechnen lässt; bei einer Beschwerde prüft ihn das Gericht. ErläutRV 988 BlgNR XXI. GP: Neue Schulden stehen in Z 1, weil ihre Verletzung die alten Gläubiger ‚nicht‘ beeinträchtigt und trotzdem zur Einstellung führen soll.

## Befunde

* **Neue Schulden sind strenger als alles andere** (`neue_schulden_ohne_verschulden`): Dafür genügt der Antrag eines Gläubigers. Ob jemand geschädigt ist oder den Schuldner ein Verschulden trifft, fragt § 211 Abs 1 Z 1 nicht.
* **Nicht kommen ist gefährlicher als eine Pflicht zu verletzen** (`io_obliegenheit_einvernahme`): Wer der Ladung nicht folgt, verliert das Verfahren auch dann, wenn er nichts falsch gemacht hat.
* **Ohne Antrag bleibt eine Verletzung folgenlos** (`ohne_antrag_keine_einstellung`), selbst wenn sie im Akt steht. Der Treuhänder muss die Gläubiger aber informieren, wenn sie offenkundig ist (`io_obliegenheit_information`).
* **Nach Ablauf der Abtretung ist es zu spät** (`io_obliegenheit_jahresfrist`): Dann hilft dem Gläubiger nur mehr der Widerruf nach § 216.

## Auslegung

* **Neue Schulden, Z 1 oder Z 2:** Das Modell prüft sie nur nach Z 1. Für die Glaubhaftmachung nennt das Gesetz nur die Z 2.
* **Unklares Verschulden** zählt gegen den Schuldner. Das folgt aus dem Aufbau der Z 2: Die Verletzung genügt, und „dies gilt nicht, wenn den Schuldner kein Verschulden trifft“ ist die Ausnahme. Das OLG Wien sagt es ebenso, aber nur nebenbei (6 R 245/26g). Ist unklar, ob überhaupt eine Verletzung oder ein Schaden vorliegt, bleibt die Antwort `offen`.
* **Jahresfrist:** Ob sie an einem freien Tag am Ende rückt, ist nicht entschieden; das Modell antwortet dort `offen`.
* **Zahlungen an Gläubiger** (Abs 1 Z 6): Gemeint sind im Modell nur die Insolvenzgläubiger. Wörtlich steht dort „der Gläubiger“; dann dürfte der Schuldner aber nicht einmal seine laufende Miete selbst zahlen.
* **Verletzungen, die andauern:** Der OGH lässt das Jahr nur beiseite, wenn jemand nicht arbeitet und nicht sucht (RS0119115). Ob das auch für andere gilt, etwa für neue Schulden oder eine behaltene Erbschaft, ist nicht entschieden; nach dem Jahr antwortet das Modell dort `offen`. Eine Verurteilung dauert nicht an.
* **Nach dem Ende der Abtretung** stellt das Gericht auch nach § 210a nicht mehr ein: Die Pflichten gelten nur „während der Rechtswirksamkeit der Abtretungserklärung“. Es zählt der Tag, an dem der Schuldner ausbleibt oder schweigt.
* **Zwei Wochen Nachfrist** (Abs 1 Z 5a): Das Gericht setzt sie, daher gilt § 126 ZPO.
* **Selbständige:** Herauszugeben ist der höhere von zwei Beträgen: der pfändbare Teil des angemessenen Lohns oder der pfändbare Teil eines Lohns in Höhe des Gewinns.
* **Fehlt der Hinweis in der Ladung,** folgt aus dem Ausbleiben nichts.

## Spannungen

### Ein Jahr Zeit, aber nur bis zum Ende der Abtretung
**Art:** Einschränkung

**Wortlaut:** § 211 Abs 1 (`NOR40118531`): „Der Antrag kann nur binnen eines Jahres nach dem Zeitpunkt gestellt werden, in dem“ die Verletzung „dem Insolvenzgläubiger bekanntgeworden ist“.

**Rechtsprechung:** OGH 8 Ob 103/24s, RS0135278 (2024): »Nur wenn bei Ende der Laufzeit der Abtretungserklärung bereits ein (offener) Antrag« vorliegt, wird darüber entschieden; ein späterer ist verspätet. 8 Ob 118/14g (2014) betraf die frühere Restschuldbefreiung nach Billigkeit.

**Modell:** `rechtzeitig` lehnt Anträge nach dem Ende der Laufzeit ab, auch wenn das Jahr noch läuft (`io_obliegenheit_jahresfrist`).

### Wer nicht arbeitet, kann sich nicht auf das Jahr berufen
**Art:** Einschränkung

**Wortlaut:** § 211 Abs 1 (`NOR40118531`): „nur binnen eines Jahres“, seit die Verletzung „bekanntgeworden ist“.

**Rechtsprechung:** OGH RS0119115 (zur KO, 2004): Wer weder arbeitet noch Arbeit sucht, »verwirklicht« »einen Dauertatbestand«, bis zu dessen Ende ein Gläubiger den Antrag jederzeit stellen kann, »ohne Rücksicht auf die Jahresfrist«.

**Modell:** Dauert es an, dass der Schuldner nicht arbeitet, zählt das Jahr nicht (`Antrag.rechtzeitig`, `io_obliegenheit_jahresfrist`).

### Steuerschulden sind keine neuen Schulden
**Art:** Einschränkung

**Wortlaut:** § 210 Abs 1 Z 8 (`NOR40236991`): „keine neuen Schulden einzugehen, die er bei Fälligkeit nicht bezahlen kann“.

**Rechtsprechung:** OGH RS0119715 (zur KO, 2005): Gemeint sind »nur solche Schulden, die durch eine rechtsgeschäftliche Verpflichtungserklärung des Schuldners entstehen«, nicht etwa Einkommensteuer aus einer Arbeit.

**Modell:** `Verstoss.neueSchulden` verlangt einen Vertrag (`io_obliegenheit_neue_schulden`).

## Zeitlicher Bereich

* §§ 210 und 210a: Anträge auf Einleitung nach dem 16. Juli 2021 (§ 283 Abs 6, `NOR40237003`). Davor gab es keinen vorläufigen Betrag und keine Pflicht, die Gläubiger zu informieren (`NOR40194019`, `NOR40214127`). Die Pflicht zu Berichten (Z 5a) und zur Herausgabe von Glücksspielgewinnen gibt es seit 1. November 2017 (`NOR40118530`); das Modell rechnet nicht, für welche älteren Verfahren.
* §§ 211 und 212 gelten seit 1. Juli 2010 unverändert. Dass ein Antrag nach dem Ende der Laufzeit zu spät ist, gilt für die Restschuldbefreiung ohne Mindestquote, also für Anträge auf Einleitung seit 1. November 2017 (§ 279 Abs 3, `NOR40214130`). Davor waren spätere Anträge möglich, wenn nach Billigkeit zu entscheiden war (8 Ob 118/14g); das rechnet das Modell nicht.

## Nicht modelliert

* Die Hemmung der Antragsfristen nach § 2 1. COVID-19-JuBG (22. März bis 30. April 2020, `Grundlagen.HemmungFruehjahr2020`) rechnen die Fristen dieses Moduls nicht ein.

* Welche Arbeit zumutbar ist, wie lange „unverzüglich“ dauert, Vernehmung des Treuhänders, Neuberechnung des vorläufigen Betrags, Verfahren über die Wiederaufnahme.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 210, 210a, 211, 212 IO (Obliegenheiten im Abschöpfungsverfahren, Auskunft, vorzeitige Einstellung, Wiederaufnahme), OGH 8 Ob 41/12f, 8 Ob 83/19t, 8 Ob 83/23y, 8 Ob 104/23m, 8 Ob 103/24s, 8 Ob 7/26a, OLG Wien 6 R 245/26g | `io_obliegenheit_arbeit`, `io_obliegenheit_vermoegen`, `io_obliegenheit_auskunft`, `io_obliegenheit_bericht`, `io_obliegenheit_neue_schulden`, `io_obliegenheit_selbstaendig`, `io_obliegenheit_information`, `io_obliegenheit_jahresfrist`, `io_obliegenheit_verschulden`, `neue_schulden_ohne_verschulden`, `ohne_antrag_keine_einstellung`, `io_obliegenheit_einvernahme`, `io_obliegenheit_tod`, `io_obliegenheit_rekurs`, `io_obliegenheit_wirkung`, `io_obliegenheit_wiederaufnahme`

namespace AustrianLawLean.IO.AbschoepfungObliegenheiten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Abschoepfung (Erwerb Verurteilung)
open AustrianLawLean.ZPO.Bevollmaechtigte34 (tagesfristEnde)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Die Pflichten (§ 210) -/

/-- Woher Vermögen kommt, das der Schuldner in dieser Zeit erwirbt. -/
inductive Erworben where
  /-- Erbschaft, Vermächtnis oder Pflichtteil. -/
  | vonTodesWegen
  /-- Mit Rücksicht auf ein künftiges Erbrecht, etwa eine vorweggenommene Erbschaft. -/
  | kuenftigesErbrecht
  /-- Geschenk oder andere unentgeltliche Zuwendung. -/
  | geschenk
  /-- Gewinn in einem Glücksspiel. -/
  | gluecksspiel
  /-- Etwas anderes, etwa aus dem unpfändbaren Einkommen erspart. -/
  | anderes
  deriving DecidableEq, Repr

/-- Was dem Schuldner vorgeworfen wird. -/
inductive Verstoss where
  /-- Er arbeitet nicht angemessen oder bemüht sich nicht (Z 1). -/
  | arbeit (e : Erwerb)
  /-- Er gibt erworbenes Vermögen nicht heraus (Z 2). -/
  | behalten (woher : Erworben)
  /-- Er meldet einen Umzug oder einen neuen Arbeitgeber nicht (Z 3). `unverzueglich`: Er hat es doch unverzüglich gemeldet. -/
  | wechsel (unverzueglich : Wertung)
  /-- Er verheimlicht etwas oder lässt sich einen Erwerb entgehen (Z 4). `erfasst`: Es sind abgetretene Bezüge oder Vermögen nach Z 2. -/
  | verheimlicht (erfasst : Wertung)
  /-- Er gibt keine Auskunft (Z 5). `verlangt`: Gericht oder Treuhänder haben sie verlangt. -/
  | auskunft (verlangt : Bool)
  /-- Er berichtet nicht zum festgesetzten Termin (Z 5a). `nachfrist`: Tag, an dem ihm die Nachfrist zugestellt wurde. `bericht`: Tag, an dem er doch berichtet hat. `heute`: Tag der Beurteilung. -/
  | bericht (nachfrist bericht : Option Datum) (heute : Datum)
  /-- Er zahlt selbst an einen Gläubiger statt an den Treuhänder (Z 6). `anInsolvenzglaeubiger`: Der Gläubiger ist Insolvenzgläubiger, nicht etwa der Vermieter mit der laufenden Miete. -/
  | zahlung (anInsolvenzglaeubiger : Bool)
  /-- Er räumt einem Insolvenzgläubiger einen besonderen Vorteil ein (Z 7). -/
  | vorteil
  /-- Er macht neue Schulden (Z 8). `vertrag`: Sie kommen aus einem Vertrag, den er geschlossen hat. `zahlbar`: Er kann sie bei Fälligkeit zahlen. -/
  | neueSchulden (vertrag : Bool) (zahlbar : Wertung)
  /-- Er ist selbständig und führt weniger ab, als er muss (Abs 2), in Cent. -/
  | selbstaendig (abgefuehrt geschuldet : Nat)
  deriving DecidableEq, Repr

/-- § 210 Abs 1 Z 5a: Letzter Tag der Nachfrist von zwei Wochen. -/
def nachfristEnde (zustellung : Datum) : Nat := tagesfristEnde (argKalender .offen) zustellung.toTag 14

/-- § 210: Verletzt er damit eine Pflicht?
    * @key p210/abs1/satz1
    * @key p210/abs1/z1
    * @key p210/abs1/z2
    * @key p210/abs1/z3
    * @key p210/abs1/z4
    * @key p210/abs1/z5
    * @key p210/abs1/z5a
    * @key p210/abs1/z6
    * @key p210/abs1/z7
    * @key p210/abs1/z8 -/
def Verstoss.verletzt : Verstoss → Wertung
  | .arbeit e => e.verletzt
  | .behalten woher => Wertung.ofBool (woher ≠ .anderes)
  | .wechsel unverzueglich => unverzueglich.nicht
  | .verheimlicht erfasst => erfasst
  | .auskunft verlangt => Wertung.ofBool verlangt
  | .bericht none _ _ => .nein
  | .bericht (some z) b heute => Wertung.ofBool (match b with
    | some d => nachfristEnde z < d.toTag
    | none => nachfristEnde z < heute.toTag)
  | .zahlung anInsolvenzglaeubiger => Wertung.ofBool anInsolvenzglaeubiger
  | .vorteil => .ja
  | .neueSchulden vertrag zahlbar => (Wertung.ofBool vertrag).und zahlbar.nicht
  | .selbstaendig abgefuehrt geschuldet => Wertung.ofBool (decide (abgefuehrt < geschuldet))

/-- Wer sucht, aber nichts findet, verletzt nichts. Teilzeit ohne guten Grund ist eine Verletzung, mit Kinderbetreuung kommt es darauf an. -/
theorem io_obliegenheit_arbeit : (Verstoss.arbeit (.ohne .ja .nein)).verletzt = .nein ∧ (Verstoss.arbeit (.ohne .ja .ja)).verletzt = .ja ∧ (Verstoss.arbeit (.arbeitet .nein)).verletzt = .ja ∧ (Verstoss.arbeit (.arbeitet .offen)).verletzt = .offen := by
  decide

/-- Erbschaft, Vorempfang, Geschenk und Lottogewinn gehen an den Treuhänder, Erspartes nicht. -/
theorem io_obliegenheit_vermoegen : ([Erworben.vonTodesWegen, .kuenftigesErbrecht, .geschenk, .gluecksspiel].all fun w => (Verstoss.behalten w).verletzt = .ja) = true ∧ (Verstoss.behalten .anderes).verletzt = .nein ∧ (Verstoss.verheimlicht .ja).verletzt = .ja ∧ (Verstoss.verheimlicht .nein).verletzt = .nein := by
  decide

/-- Auskunft schuldet er nur auf Verlangen, Umzug und neuen Arbeitgeber muss er von sich aus melden. Die alte Bank darf er nicht selbst bezahlen, die laufende Miete schon. -/
theorem io_obliegenheit_auskunft : (Verstoss.auskunft true).verletzt = .ja ∧ (Verstoss.auskunft false).verletzt = .nein ∧ (Verstoss.wechsel .nein).verletzt = .ja ∧ (Verstoss.wechsel .ja).verletzt = .nein ∧ (Verstoss.wechsel .offen).verletzt = .offen ∧ (Verstoss.zahlung true).verletzt = .ja ∧ (Verstoss.zahlung false).verletzt = .nein ∧ Verstoss.vorteil.verletzt = .ja := by
  decide

/-- Nachfrist zugestellt am 3. März 2027: Bis 17. März kann er den Bericht nachholen. Ohne Nachfrist ist noch nichts verletzt. Endet sie am Ostermontag, 29. März, geht es noch am Dienstag. -/
theorem io_obliegenheit_bericht :
    let v := fun b h => (Verstoss.bericht (some ⟨2027, 3, 3⟩) b h).verletzt
    v (some ⟨2027, 3, 17⟩) ⟨2027, 4, 1⟩ = .nein ∧ v (some ⟨2027, 3, 18⟩) ⟨2027, 4, 1⟩ = .ja ∧ v none ⟨2027, 3, 17⟩ = .nein ∧ v none ⟨2027, 3, 18⟩ = .ja ∧ (Verstoss.bericht none none ⟨2027, 4, 1⟩).verletzt = .nein ∧ (Verstoss.bericht (some ⟨2027, 3, 15⟩) (some ⟨2027, 3, 30⟩) ⟨2027, 4, 1⟩).verletzt = .nein ∧ (Verstoss.bericht (some ⟨2027, 3, 15⟩) (some ⟨2027, 3, 31⟩) ⟨2027, 4, 1⟩).verletzt = .ja := by
  decide +kernel

/-- Ein Handyvertrag, den er nicht zahlen kann, ist eine Verletzung, eine Steuerschuld oder ein Darlehen nach Möglichkeit und Tunlichkeit nicht. -/
theorem io_obliegenheit_neue_schulden : (Verstoss.neueSchulden true .nein).verletzt = .ja ∧ (Verstoss.neueSchulden true .ja).verletzt = .nein ∧ (Verstoss.neueSchulden false .nein).verletzt = .nein ∧ (Verstoss.neueSchulden true .offen).verletzt = .offen := by
  decide

/-- § 210 Abs 2: Was ein Selbständiger im Monat abführen muss, in Cent. `vomLohn`: pfändbarer Teil des Lohns, den er angemessen angestellt hätte. `vomGewinn`: pfändbarer Teil eines Lohns in Höhe seines Gewinns.
    * @key p210/abs2/satz1
    * @key p210/abs2/satz2
    * @nicht-modelliert p210/abs2/satz3: vorläufiger Betrag, den der Treuhänder bestimmt. -/
def abzufuehren (vomLohn vomGewinn : Nat) : Nat := max vomLohn vomGewinn

/-- Angestellt wären 285 Euro pfändbar. Geht das Geschäft schlecht, schuldet er sie trotzdem; geht es gut, schuldet er mehr. -/
theorem io_obliegenheit_selbstaendig : abzufuehren 28500 0 = 28500 ∧ abzufuehren 28500 60000 = 60000 ∧ (Verstoss.selbstaendig 28499 (abzufuehren 28500 0)).verletzt = .ja ∧ (Verstoss.selbstaendig 28500 (abzufuehren 28500 0)).verletzt = .nein := by
  decide

/-- § 210a Abs 4 mit § 283 Abs 6: Muss der Treuhänder die Gläubiger über die Verletzung informieren? `antrag`: Antrag auf das Abschöpfungsverfahren. `ausBericht`: Sie ergibt sich aus Bericht oder Auskunft über Arbeit und Arbeitssuche.
    * @key p210a/abs4 -/
def glaeubigerInformieren (antrag : Datum) (ausBericht : Bool) (offenkundig : Wertung) : Ausgang :=
  if ausBericht && Datum.lt ⟨2021, 7, 16⟩ antrag then folgeWenn offenkundig else .nichtGeregelt

/-- Nur bei offenkundigen Verletzungen, und nur bei Anträgen nach dem 16. Juli 2021. -/
theorem io_obliegenheit_information : glaeubigerInformieren ⟨2027, 1, 1⟩ true .ja = .besteht ∧ glaeubigerInformieren ⟨2027, 1, 1⟩ true .nein = .nichtGeregelt ∧ glaeubigerInformieren ⟨2027, 1, 1⟩ true .offen = .offen ∧ glaeubigerInformieren ⟨2027, 1, 1⟩ false .ja = .nichtGeregelt ∧ glaeubigerInformieren ⟨2021, 7, 17⟩ true .ja = .besteht ∧ glaeubigerInformieren ⟨2021, 7, 16⟩ true .ja = .nichtGeregelt := by
  decide

/-! ## Einstellung auf Antrag (§ 211 Abs 1) -/

/-- Worauf ein Antrag auf Einstellung gestützt wird. -/
inductive Grund where
  /-- Auf Verurteilungen (Z 1). -/
  | verurteilt (l : List Verurteilung)
  /-- Auf eine Verletzung der Pflichten. `beeintraechtigt`: Die Insolvenzgläubiger bekommen dadurch weniger. `keinVerschulden`: Den Schuldner trifft kein Verschulden. `dauertAn`: Sie dauert beim Antrag noch an, etwa weil der Schuldner weiter keine Arbeit sucht. -/
  | verstoss (v : Verstoss) (beeintraechtigt keinVerschulden : Wertung) (dauertAn : Bool)
  deriving DecidableEq, Repr

/-- Fällt der Grund unter Z 2? Neue Schulden stehen in Z 1. -/
def Grund.nachZ2 : Grund → Bool
  | .verurteilt _ | .verstoss (.neueSchulden _ _) _ _ _ => false
  | .verstoss _ _ _ _ => true

/-- § 211 Abs 1 Z 1 und 2: Reicht der Grund für die Einstellung? Unklares Verschulden zählt gegen den Schuldner.
    * @key p211/abs1/z1
    * @key p211/abs1/z2 -/
def Grund.reicht (g : Grund) : Wertung := match g with
  | .verurteilt l => Wertung.ofBool (l.any Verurteilung.schadet)
  | .verstoss v beeintraechtigt keinVerschulden _ =>
    if g.nachZ2 then v.verletzt.und (beeintraechtigt.und (Wertung.ofBool (keinVerschulden ≠ .ja))) else v.verletzt

/-- Ohne Verschulden oder ohne Schaden für die Gläubiger wird nicht eingestellt. Lässt sich das Verschulden nicht klären, schon. -/
theorem io_obliegenheit_verschulden :
    let g := fun b k => (Grund.verstoss (.behalten .vonTodesWegen) b k false).reicht
    g .ja .nein = .ja ∧ g .ja .offen = .ja ∧ g .ja .ja = .nein ∧ g .nein .nein = .nein ∧ g .offen .nein = .offen ∧ (Grund.verstoss (.behalten .anderes) .ja .nein false).reicht = .nein ∧ (Grund.verurteilt [⟨.betruegerischeKrida, true, false, false⟩]).reicht = .ja ∧ (Grund.verurteilt [⟨.andere, true, false, false⟩]).reicht = .nein := by
  decide

/-- Bei neuen Schulden spielt es keine Rolle, ob jemand geschädigt ist oder den Schuldner ein Verschulden trifft. -/
theorem neue_schulden_ohne_verschulden (beeintraechtigt keinVerschulden : Wertung) (dauertAn : Bool) : (Grund.verstoss (.neueSchulden true .nein) beeintraechtigt keinVerschulden dauertAn).reicht = .ja := by
  simp [Grund.reicht, Grund.nachZ2, Verstoss.verletzt, Wertung.ofBool, Wertung.nicht, Wertung.und]

/-- Ein Antrag auf vorzeitige Einstellung. -/
structure Antrag where
  /-- Er kommt von einem Insolvenzgläubiger. -/
  vonInsolvenzglaeubiger : Bool
  /-- Worauf er sich stützt. -/
  grund : Grund
  /-- Der Grund ist glaubhaft gemacht. -/
  glaubhaft : Wertung
  /-- Seit diesem Tag weiß der Gläubiger davon. -/
  bekannt : Datum
  /-- An diesem Tag ist der Antrag bei Gericht. -/
  tag : Datum
  deriving DecidableEq, Repr

/-- § 211 Abs 1 vorletzter Satz mit 8 Ob 103/24s und RS0119115: Kommt der Antrag rechtzeitig? `ende`: letzter Tag der Abtretungserklärung. Dauert eine andere Verletzung als fehlende Arbeit an, ist es nach dem Jahr `offen`.
    * @key p211/abs1/s1/satz1 -/
def Antrag.rechtzeitig (a : Antrag) (ende : Datum) : Wertung :=
  if Datum.lt ende a.tag then .nein
  else match a.grund, inFristVerschiebungOffen (argKalender .offen) (a.bekannt.plusJahre 1) a.tag with
    | .verstoss (.arbeit _) _ _ true, _ => .ja
    | .verstoss _ _ _ true, .nein => .offen
    | _, w => w

/-- Ein Beispiel: Der Schuldner behält eine Erbschaft. Der Gläubiger weiß das seit 2. März 2028. -/
def beispiel : Antrag := ⟨true, .verstoss (.behalten .vonTodesWegen) .ja .nein false, .ja, ⟨2028, 3, 2⟩, ⟨2028, 6, 1⟩⟩

/-- Der Gläubiger hat bis 2. März 2029 Zeit. Läuft die Abtretung schon am 31. Dezember 2028 ab, muss der Antrag bis dahin da sein. Sucht jemand dauernd keine Arbeit, zählt das Jahr nicht. Behält er dauernd eine Erbschaft, ist das nicht geklärt. Wäre der letzte Tag ein Samstag, ist der Montag danach offen. -/
theorem io_obliegenheit_jahresfrist :
    let r := fun t e => ({ beispiel with tag := t }).rechtzeitig e
    let d := fun v t => ({ beispiel with grund := .verstoss v .ja .nein true, tag := t }).rechtzeitig ⟨2032, 1, 1⟩
    let arbeitslos : Verstoss := .arbeit (.ohne .nein .nein)
    r ⟨2029, 3, 2⟩ ⟨2032, 1, 1⟩ = .ja ∧ r ⟨2029, 3, 3⟩ ⟨2032, 1, 1⟩ = .nein ∧ r ⟨2028, 12, 31⟩ ⟨2028, 12, 31⟩ = .ja ∧ r ⟨2029, 1, 1⟩ ⟨2028, 12, 31⟩ = .nein ∧ d arbeitslos ⟨2031, 1, 1⟩ = .ja ∧ d arbeitslos ⟨2032, 1, 2⟩ = .nein ∧ d (.behalten .vonTodesWegen) ⟨2029, 3, 2⟩ = .ja ∧ d (.behalten .vonTodesWegen) ⟨2029, 3, 3⟩ = .offen ∧ d (.behalten .vonTodesWegen) ⟨2032, 1, 2⟩ = .nein ∧ ({ beispiel with grund := .verstoss arbeitslos .ja .nein false, tag := ⟨2031, 1, 1⟩ }).rechtzeitig ⟨2032, 1, 1⟩ = .nein ∧ ({ beispiel with bekannt := ⟨2028, 3, 3⟩, tag := ⟨2029, 3, 5⟩ }).rechtzeitig ⟨2032, 1, 1⟩ = .offen := by
  decide +kernel

/-- § 211 Abs 1: Stellt das Gericht auf diesen Antrag hin ein?
    * @key p211/abs1/satz1
    * @key p211/abs1/s1/satz2 -/
def Antrag.erfolgreich (a : Antrag) (ende : Datum) : Wertung :=
  if a.vonInsolvenzglaeubiger then
    (a.rechtzeitig ende).und ((if a.grund.nachZ2 then a.glaubhaft else .ja).und a.grund.reicht)
  else .nein

/-! ## Einvernahme und Tod (§ 210a, § 211 Abs 2 und 3) -/

/-- Wie die Einvernahme des Schuldners verlaufen ist. -/
structure Einvernahme where
  /-- Er war ordnungsgemäß geladen, mit Hinweis auf die drohende Einstellung. -/
  geladenMitHinweis : Bool
  /-- Er ist gekommen oder hat, wo das Gericht es so aufgetragen hat, schriftlich geantwortet. -/
  erschienen : Bool
  /-- Er hat eine genügende Entschuldigung. -/
  entschuldigt : Wertung
  /-- Er hat über die Erfüllung seiner Pflichten Auskunft gegeben. -/
  auskunft : Bool
  deriving DecidableEq, Repr

/-- § 210a Abs 3 und § 211 Abs 2: Führt der Verlauf zwingend zur Einstellung?
    * @key p210a/abs2/satz2
    * @key p210a/abs3/satz1
    * @key p210a/abs3/satz2
    * @key p211/abs2/satz2
    * @key p211/abs2/satz3
    * @key p211/abs2/satz4
    * @nicht-modelliert p210a/abs3/satz3: Protokoll an den Treuhänder.
    * @nicht-modelliert p211/abs2/satz1: Vernehmung des Treuhänders. -/
def Einvernahme.verweigert (e : Einvernahme) : Wertung :=
  if !e.geladenMitHinweis then .nein else if e.erschienen then Wertung.ofBool (!e.auskunft) else e.entschuldigt.nicht

/-- Was das Gericht zur Einstellung bringt. -/
inductive Anlass where
  /-- Ein Antrag. `einvernahme`: Verlauf der Einvernahme dazu, wenn es eine gab. -/
  | antrag (a : Antrag) (einvernahme : Option Einvernahme)
  /-- Die Mitteilung des Treuhänders, dass der Schuldner ihm eine verlangte Auskunft oder einen Bericht nicht gegeben hat (§ 210a Abs 2). `tag`: Tag, an dem er danach einvernommen wurde, ausblieb oder schwieg. -/
  | mitteilung (tag : Datum) (einvernahme : Einvernahme)
  /-- Der Schuldner ist gestorben. -/
  | tod
  /-- Das Gericht bemerkt selbst eine Verletzung oder jemand anderer regt die Einstellung an. -/
  | sonst
  deriving DecidableEq, Repr

/-- §§ 210a, 211: Ist das Abschöpfungsverfahren vorzeitig einzustellen? Die Einvernahme nach § 211 Abs 2 gibt es nur bei einem zulässigen und glaubhaft gemachten Antrag nach Z 2. Auf eine Mitteilung hin geht es nur, solange die Abtretung läuft.
    * @key p211/abs3
    * @nicht-modelliert p210a/abs2/satz1: Mitteilung des Treuhänders und Pflicht des Gerichts, den Schuldner einzuvernehmen.
    * @nicht-modelliert p210a/abs1: Der Treuhänder verlangt einen Bericht, wenn deutlich weniger eingeht. -/
def einstellen (ende : Datum) : Anlass → Wertung
  | .tod => .ja
  | .sonst => .nein
  | .mitteilung tag e => if Datum.lt ende tag then .nein else e.verweigert
  | .antrag a none => a.erfolgreich ende
  | .antrag a (some e) =>
    if a.vonInsolvenzglaeubiger && a.grund.nachZ2 then ((a.rechtzeitig ende).und (a.glaubhaft.und e.verweigert)).oder (a.erfolgreich ende)
    else a.erfolgreich ende

/-- Wer unentschuldigt nicht kommt oder schweigt, verliert das Verfahren, auch ohne jede Verletzung. Mit Entschuldigung, ohne Hinweis in der Ladung oder nach dem Ende der Abtretung nicht. -/
theorem io_obliegenheit_einvernahme :
    let ende : Datum := ⟨2032, 1, 1⟩
    let t : Datum := ⟨2028, 6, 1⟩
    let harmlos : Antrag := { beispiel with grund := .verstoss (.behalten .anderes) .ja .nein false }
    einstellen ende (.mitteilung t ⟨true, false, .nein, false⟩) = .ja ∧ einstellen ende (.mitteilung t ⟨true, true, .nein, false⟩) = .ja ∧ einstellen ende (.mitteilung t ⟨true, true, .nein, true⟩) = .nein ∧ einstellen ende (.mitteilung t ⟨true, false, .ja, false⟩) = .nein ∧ einstellen ende (.mitteilung t ⟨true, false, .offen, false⟩) = .offen ∧ einstellen ende (.mitteilung t ⟨false, false, .nein, false⟩) = .nein ∧ einstellen ende (.mitteilung ⟨2032, 1, 1⟩ ⟨true, false, .nein, false⟩) = .ja ∧ einstellen ende (.mitteilung ⟨2032, 1, 2⟩ ⟨true, false, .nein, false⟩) = .nein ∧
    einstellen ende (.antrag harmlos (some ⟨true, false, .nein, false⟩)) = .ja ∧ einstellen ende (.antrag harmlos (some ⟨true, true, .nein, true⟩)) = .nein ∧ einstellen ende (.antrag { harmlos with glaubhaft := .nein } (some ⟨true, false, .nein, false⟩)) = .nein ∧ einstellen ende (.antrag beispiel (some ⟨true, true, .nein, true⟩)) = .ja := by
  decide +kernel

/-- Mit einem begründeten Antrag wird eingestellt. Ist er nicht glaubhaft gemacht, zu spät oder kommt er nicht von einem Insolvenzgläubiger, nicht. Von sich aus greift das Gericht eine Verletzung nicht auf. -/
theorem ohne_antrag_keine_einstellung :
    let ende : Datum := ⟨2032, 1, 1⟩
    let neu : Antrag := { beispiel with grund := .verstoss (.neueSchulden true .nein) .nein .ja false }
    einstellen ende (.antrag beispiel none) = .ja ∧ einstellen ende (.antrag { beispiel with glaubhaft := .nein } none) = .nein ∧ einstellen ende (.antrag { beispiel with vonInsolvenzglaeubiger := false } none) = .nein ∧ einstellen ende (.antrag { beispiel with vonInsolvenzglaeubiger := false } (some ⟨true, false, .nein, false⟩)) = .nein ∧ einstellen ⟨2028, 5, 31⟩ (.antrag beispiel none) = .nein ∧ einstellen ende (.antrag neu none) = .ja ∧ einstellen ende (.antrag { neu with glaubhaft := .nein } none) = .ja ∧ einstellen ende (.antrag { neu with grund := .verurteilt [] } (some ⟨true, false, .nein, false⟩)) = .nein ∧ einstellen ende .sonst = .nein := by
  decide +kernel

/-- Stirbt der Schuldner, endet das Verfahren immer. -/
theorem io_obliegenheit_tod (ende : Datum) : einstellen ende .tod = .ja := rfl

/-! ## Folgen (§ 211 Abs 4 und 5, § 212) -/

/-- Wie in 8 Ob 7/26a: bekannt gemacht am 7. August 2025. Der Rekurs vom 5. September ist zu spät, obwohl der Brief erst am 25. August kam. Letzter Tag war der 21. August.
    * @nicht-modelliert p211/abs4: Pflicht zur Bekanntmachung. -/
theorem io_obliegenheit_rekurs :
    let r := Bekanntmachung.rekursRechtzeitig true (some ⟨2025, 8, 7⟩) (some ⟨2025, 8, 25⟩)
    r ⟨2025, 8, 21⟩ = .ja ∧ r ⟨2025, 8, 22⟩ = .nein ∧ r ⟨2025, 9, 5⟩ = .nein := by
  decide +kernel

/-- § 211 Abs 5: Gelten Abtretung, Amt des Treuhänders und Exekutionssperre an diesem Tag noch? `rechtskraft`: Tag, an dem die Einstellung rechtskräftig wurde.
    * @key p211/abs5 -/
def giltNoch (rechtskraft : Option Datum) (tag : Datum) : Bool := rechtskraft.all (Datum.lt tag ·)

/-- Alle drei enden zugleich mit der Rechtskraft, nicht schon mit dem Beschluss. -/
theorem io_obliegenheit_wirkung : giltNoch none ⟨2028, 7, 1⟩ = true ∧ giltNoch (some ⟨2028, 7, 1⟩) ⟨2028, 6, 30⟩ = true ∧ giltNoch (some ⟨2028, 7, 1⟩) ⟨2028, 7, 1⟩ = false := by
  decide

/-- § 212: Wird das Insolvenzverfahren nach der Einstellung wieder aufgenommen? Es gilt dasselbe wie beim nichtigen Sanierungsplan: nur auf Antrag eines Insolvenzgläubigers und nur mit gedeckten Kosten.
    * @key p212/t1 -/
theorem io_obliegenheit_wiederaufnahme :
    let w := SanierungsplanNichtigkeit.wiederaufnehmen (einstellen ⟨2032, 1, 1⟩ (.antrag beispiel none))
    w .insolvenzglaeubiger .ja false = .besteht ∧ w .insolvenzglaeubiger .nein true = .besteht ∧ w .insolvenzglaeubiger .nein false = .ausgeschlossen ∧ w .amtswegen .ja true = .ausgeschlossen := by
  decide +kernel

end AustrianLawLean.IO.AbschoepfungObliegenheiten
