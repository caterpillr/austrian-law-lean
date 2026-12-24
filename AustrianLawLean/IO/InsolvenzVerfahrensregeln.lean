import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.ZPO.FristenFestsetzung
import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Verfahren vor dem Insolvenzgericht: Vertretung, Kosten, Verhandlung (§§ 252 bis 254 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 252 (`NOR40194583`), § 253 (`NOR40118045`), § 254 (`NOR40254170`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: Zuständigkeit (§ 63) in `IO.Insolvenzgericht`, Fristen und Rekurs (§§ 259, 260) in `IO.InsolvenzRekurs`, Vertretung des Schuldners durch die Schuldenberatung (§ 192) in `IO.PrivatinsolvenzEigenverwaltung`, Inkrafttreten (§ 285, `NOR40254171`).

* **§ 252:** Wo die Insolvenzordnung nichts anderes sagt, gelten die Jurisdiktionsnorm (JN) und die Zivilprozessordnung (ZPO) „sinngemäß“.
* **§ 253 Abs 1 und 2:** Es entscheidet ein Einzelrichter. Vereinbarungen über die Zuständigkeit „sind unwirksam“.
* **§ 253 Abs 3 und 4:** Gläubiger können sich von einem „bevorrechteten Gläubigerschutzverband“ vertreten lassen, Arbeitnehmer mit Lohnforderungen auch von der Arbeiterkammer oder der Gewerkschaft. Erhebt der Verband für sie Rekurs, muss ein Rechtsanwalt unterschreiben.
* **§ 254 Abs 1:** Mehrere Regeln des Zivilprozesses gelten nicht: kein Kostenersatz, keine Sicherheitsleistung, kein Ruhen, keine „Hemmung von Fristen“ im Sommer und zu Weihnachten, keine Anwaltspflicht.
* **§ 254 Abs 2:** Anträge kann man schriftlich stellen oder „mündlich zu Protokoll“ geben.
* **§ 254 Abs 3a:** Das Gericht kann per Video verhandeln. Die Parteien können das „lediglich anregen“. Wer lieber selbst kommt, muss das „mindestens drei Tage vor“ dem Termin schriftlich sagen. Bei der Abstimmung über einen Sanierungs- oder Zahlungsplan muss der Schuldner persönlich da sein.
* **§ 254 Abs 4 und 5:** Das Gericht kann ohne Verhandlung entscheiden und erhebt die Tatsachen „von Amts wegen“.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 252 12/37, § 253 1/15, § 254 3/16 (zur KO §§ 171, 172, 173); VwGH IO/KO: 0/1, 0/3, 0/0; VfGH: § 254 1. Je Norm sind höchstens die 20 jüngsten Rechtssätze gelesen, dazu Suche in den Entscheidungstexten. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet. Im Volltext gelesen: 4 Ob 82/91, 8 Nc 46/15d, 8 Ob 57/22y, 8 Ob 101/26z, OLG Wien 6 R 378/23m, 6 R 31/26m, OLG Innsbruck 1 R 143/26b, 1 R 161/26z.

* **OGH 4 Ob 82/91, RS0065201** (zur KO, 1991): Nur bevorrechtete Verbände dürfen Gläubiger vertreten, andere Vereine nicht. **RS0065204** (zur KO, 1991): Im Rechtsmittelverfahren braucht der Verband einen Rechtsanwalt »bei der Rechtsmittelerhebung«.
* **OGH 8 Ob 101/26z** (2026, zur gleichen Regel für die Schuldenberatung in § 192): Die Unterschrift braucht nur das Rechtsmittel selbst, nicht die Antwort darauf.
* **OGH RS0045945** (zur KO, zuletzt 2015), **OLG Wien 6 R 31/26m** (2026): Auch wer einen Richter ablehnt, braucht im Insolvenzverfahren keinen Anwalt.
* **OGH 8 Nc 46/15d, RS0130741** (2016): Die einfache Übertragung an ein anderes Gericht nach § 31a JN ist »wegen des Prorogationsverbots« unzulässig. Die Übertragung aus Zweckmäßigkeit nach § 31 JN ist möglich (**RS0046329**, zur KO).
* **OGH 8 Ob 57/22y** (2022), **OLG Innsbruck 1 R 143/26b** (2026): Fristen laufen auch zu Weihnachten und im Sommer weiter.
* **OLG Innsbruck 1 R 161/26z** (2026): Kostenersatz gibt es auch im Rechtsmittelverfahren nicht.
* **OGH 9 ObA 29/11x, RS0127500** (zur KO, 2011): Notwendige Kosten der Betreibung kann der Gläubiger aber als Verzugsschaden gesondert geltend machen, auch die für den Anwalt bei der Tagsatzung über die Eröffnung.
* **OGH RS0044101** (zuletzt 2026): Bestätigt das Gericht zweiter Instanz den Beschluss, gibt es kein weiteres Rechtsmittel.
* **OLG Wien 6 R 378/23m, RW0001072** (2024): Die Akteneinsicht gibt Insolvenzgläubigern »nicht das Recht, in die Bücher und sonstigen Buchhaltungsunterlagen der Schuldnerin Einsicht zu nehmen«.
* **OGH RS0083783** (aus dem Außerstreitverfahren, auch zu § 254 Abs 5 geführt): Die Pflicht des Gerichts, von selbst zu ermitteln, endet, wo die Parteien dazu gar nichts Konkretes vorbringen.

**Materialien** (Auslegungshilfe): ErläutRV 612 BlgNR XXIV. GP: Zu § 254 Abs 1 Z 2: Ausgeschlossen sind nur die Regeln ‚über das Erfordernis einer Sicherheitsleistung‘; welche Art Sicherheit genügt, sagt § 56 ZPO. ErläutRV 1588 BlgNR XXV. GP zu § 260 Abs 6: Die ‚Möglichkeit, Rekurse zu Protokoll zu geben‘, ist entfallen, auch im Insolvenzverfahren.

## Befunde

* **Ohne Anwalt bis zum OGH** (`io_verfahren_anwalt`): Die Anwaltspflicht kommt nur zurück, wenn ein Verband für den Gläubiger ein Rechtsmittel erhebt.
* **Mündlich geht nur der Antrag, nicht der Rekurs** (`io_verfahren_protokoll`).
* **Ein Recht auf Video gibt es nicht, ein Recht auf persönliches Kommen schon** (`io_verfahren_persoenlich`), wenn man es rechtzeitig schriftlich ankündigt.
* **Kein Kostenersatz heißt nicht: keine Chance auf Ersatz** (`io_verfahren_kosten`).

## Auslegung

* **Drei Tage vorher:** Das Modell zählt drei Kalendertage zurück. Für Montag, den 10., ist der letzte Tag Freitag, der 7. Fällt der letzte Tag auf einen Sonntag oder Feiertag, ist nicht geklärt, ob die Mitteilung schon am Werktag davor da sein muss; für die Tage dazwischen antwortet das Modell `offen`. Verlangt man drei volle Tage dazwischen, wäre die Frist einen Tag kürzer.
* **Zu spät angekündigt:** Das Recht zu kommen entfällt; das Gericht kann es trotzdem erlauben (`nichtGeregelt`).
* **Video bei der Abstimmung:** Muss der Schuldner persönlich da sein, kann das Gericht ihn nicht zuschalten. Ob es dann andere zuschalten darf, etwa Gläubiger, ist nicht geklärt: `offen`.
* **Arbeiterkammer und Gewerkschaft:** Sie vertreten „im gleichen Umfang“ wie der Verband, also gelten auch die Berufung auf die Vollmacht und die Unterschrift des Rechtsanwalts beim Rekurs.
* **Unterschrift bei der Antwort auf ein Rechtsmittel:** 8 Ob 101/26z betrifft § 192. Das Modell überträgt das auf § 253, weil der OGH beide Sätze gleich liest.

## Zeitlicher Bereich

* §§ 252 bis 263 gelten auch für Verfahren, die am 30. Juni 2010 schon liefen (§ 273 Abs 8, `NOR40118062`).
* § 254 Abs 1 Z 4 gilt so seit 1. Mai 2011 (`NOR40118046` davor: „die verhandlungsfreie Zeit“).
* § 254 Abs 3a gilt seit 14. Juli 2023 (§ 285). Für Termine davor antworten `Videotermin.moeglich` und `Videotermin.persoenlich` mit `none`.

## Nicht modelliert

* Verhandlung nach § 59 EO, Belegschaftsorgan als Auskunftsperson, Vollstreckung der Verfügungen, wie das Gericht über die Akteneinsicht Dritter entscheidet (§ 219 ZPO).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 252 bis 254 IO (Verfahren vor dem Insolvenzgericht: anwendbare Regeln, Vertretung, Kosten, Video), OGH RS0065201, RS0065204, RS0045945, RS0130741, RS0127500, 8 Ob 101/26z, OLG Wien 6 R 378/23m, OLG Innsbruck 1 R 161/26z | `io_verfahren_zivilprozess`, `io_verfahren_kosten`, `io_verfahren_vertreter`, `io_verfahren_anwalt`, `io_verfahren_akteneinsicht`, `io_verfahren_protokoll`, `io_verfahren_video`, `io_verfahren_persoenlich`

namespace AustrianLawLean.IO.InsolvenzVerfahrensregeln

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristfunktion Fristfunktion.ende)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Welche Regeln des Zivilprozesses gelten (§§ 252, 253 Abs 2, § 254 Abs 1) -/

/-- Was ein Anwalt dem anderen direkt schicken könnte. -/
inductive Schriftsatz where
  /-- Eine schriftliche Forderungsanmeldung. -/
  | forderungsanmeldung
  /-- Ein Antrag auf Abschluss eines Sanierungsplans. -/
  | sanierungsplanantrag
  /-- Ein anderer Schriftsatz. -/
  | anderer
  deriving DecidableEq, Repr

/-- Eine Regel aus der Jurisdiktionsnorm oder der Zivilprozessordnung. Die Anwaltspflicht steht bei `anwaltNoetig`. -/
inductive Prozessregel where
  /-- Wer verliert, ersetzt dem anderen die Kosten. -/
  | kostenersatz
  /-- Eine Partei muss Sicherheit leisten. -/
  | sicherheitErforderlich
  /-- Welche Art Sicherheit genügt (§ 56 ZPO). -/
  | artDerSicherheit
  /-- Das Verfahren ruht, etwa weil niemand kommt. -/
  | ruhen
  /-- Fristen stehen im Sommer und zu Weihnachten still (§ 222 ZPO). -/
  | fristenhemmung
  /-- Anwälte schicken einander Schriftsätze direkt (§ 112 ZPO). -/
  | direktzustellung (s : Schriftsatz)
  /-- Die Parteien vereinbaren ein Gericht. -/
  | gerichtVereinbaren
  /-- Das Verfahren geht auf Antrag aller Parteien an ein anderes Gericht (§ 31a JN). -/
  | uebertragungAufAntrag
  /-- Ein höheres Gericht überträgt es aus Zweckmäßigkeit (§ 31 JN). -/
  | uebertragungZweckmaessig
  /-- Eine andere Regel. `verdraengt`: Die Insolvenzordnung ordnet dazu etwas anderes an. -/
  | andere (verdraengt : Wertung)
  deriving DecidableEq, Repr

/-- §§ 252, 253 Abs 2 und § 254 Abs 1 mit RS0130741 und RS0046329: Gilt die Regel im Insolvenzverfahren?
    * @key p252/t1
    * @key p253/abs2
    * @key p254/abs1/satz1
    * @key p254/abs1/z1
    * @key p254/abs1/z2
    * @key p254/abs1/z3
    * @key p254/abs1/z4
    * @key p254/abs1/z5 -/
def Prozessregel.gilt : Prozessregel → Ausgang
  | .kostenersatz | .sicherheitErforderlich | .ruhen | .fristenhemmung | .gerichtVereinbaren | .uebertragungAufAntrag => .ausgeschlossen
  | .direktzustellung .anderer | .artDerSicherheit | .uebertragungZweckmaessig => .besteht
  | .direktzustellung _ => .ausgeschlossen
  | .andere verdraengt => befugnis verdraengt.nicht

/-- Kein Kostenersatz, kein Ruhen, keine Pause im Sommer. Was nicht ausgenommen ist, gilt. -/
theorem io_verfahren_zivilprozess :
    [Prozessregel.kostenersatz, .sicherheitErforderlich, .ruhen, .fristenhemmung, .gerichtVereinbaren, .uebertragungAufAntrag, .direktzustellung .forderungsanmeldung, .direktzustellung .sanierungsplanantrag].all (·.gilt = .ausgeschlossen) = true ∧
    [Prozessregel.artDerSicherheit, .uebertragungZweckmaessig, .direktzustellung .anderer, .andere .nein].all (·.gilt = .besteht) = true ∧ (Prozessregel.andere .ja).gilt = .ausgeschlossen ∧ (Prozessregel.andere .offen).gilt = .offen := by
  decide

/-- Wie ein Gläubiger seine Anwaltskosten zurückbekommen will. -/
inductive Kostenweg where
  /-- Durch Kostenersatz im Insolvenzverfahren, auch in höherer Instanz. -/
  | imVerfahren
  /-- Gesondert als Schaden, weil der Schuldner in Verzug war. `notwendig`: Die Kosten waren notwendig und zweckentsprechend. -/
  | alsVerzugsschaden (notwendig : Wertung)
  deriving DecidableEq, Repr

/-- § 254 Abs 1 Z 1 mit RS0127500: Kommt der Ersatz auf diesem Weg in Betracht? -/
def Kostenweg.moeglich : Kostenweg → Ausgang
  | .imVerfahren => Prozessregel.kostenersatz.gilt
  | .alsVerzugsschaden notwendig => folgeWenn notwendig

/-- Im Insolvenzverfahren zahlt jeder seinen Anwalt selbst. Als Verzugsschaden kommen notwendige Kosten in Betracht. -/
theorem io_verfahren_kosten : Kostenweg.imVerfahren.moeglich = .ausgeschlossen ∧ (Kostenweg.alsVerzugsschaden .ja).moeglich = .besteht ∧ (Kostenweg.alsVerzugsschaden .nein).moeglich = .nichtGeregelt ∧ (Kostenweg.alsVerzugsschaden .offen).moeglich = .offen := by
  decide

/-! ## Vertretung der Gläubiger (§ 253 Abs 3 und 4, § 254 Abs 1 Z 6) -/

/-- Wer einen Gläubiger vertreten will. -/
inductive Vertreter where
  /-- Ein bevorrechteter Gläubigerschutzverband. -/
  | bevorrechteterVerband
  /-- Ein anderer Verein, der Gläubiger schützen will. -/
  | andererVerband
  /-- Die gesetzliche Interessenvertretung oder die Gewerkschaft, etwa die Arbeiterkammer. `arbeitsrechtssache`: Ein Streit über die Forderung wäre eine Arbeitsrechtssache nach § 50 ASGG. -/
  | interessenvertretung (arbeitsrechtssache : Wertung)
  deriving DecidableEq, Repr

/-- § 253 Abs 3 Satz 1 und Abs 4 mit RS0065201: Darf er vertreten?
    * @key p253/abs3/satz1
    * @key p253/abs4 -/
def Vertreter.darf : Vertreter → Ausgang
  | .bevorrechteterVerband => .besteht
  | .andererVerband => .ausgeschlossen
  | .interessenvertretung arbeitsrechtssache => folgeWenn arbeitsrechtssache

/-- Wer für den Verband vor Gericht auftritt. -/
inductive Auftretender where
  /-- Ein Organ, das nach der Satzung bestellt ist. -/
  | organ
  /-- Jemand, der beim Verband angestellt ist. -/
  | bediensteter
  /-- Ein gesetzlich befugter Parteienvertreter, etwa ein Rechtsanwalt. -/
  | parteienvertreter
  /-- Jemand anderer, etwa ein freier Mitarbeiter. -/
  | andere
  deriving DecidableEq, Repr

/-- § 253 Abs 3 Satz 3: Darf diese Person für den Verband die Eröffnung beantragen und in erster Instanz auftreten?
    * @key p253/abs3/satz3 -/
def Auftretender.genuegt (a : Auftretender) : Bool := a ≠ .andere

/-- § 253 Abs 3 Satz 2 und Abs 4: Genügt es, dass sich der Vertreter auf die Vollmacht beruft, ohne sie vorzulegen?
    * @key p253/abs3/satz2 -/
def Vertreter.berufungGenuegt (v : Vertreter) : Ausgang := match v.darf with
  | .ausgeschlossen => .nichtGeregelt
  | a => a

/-- Ein bevorrechteter Verband darf vertreten und muss keine Vollmacht vorlegen, ein anderer Verein darf gar nicht. Die Arbeiterkammer darf es bei Lohnforderungen. -/
theorem io_verfahren_vertreter :
    Vertreter.bevorrechteterVerband.darf = .besteht ∧ Vertreter.andererVerband.darf = .ausgeschlossen ∧ (Vertreter.interessenvertretung .ja).darf = .besteht ∧ (Vertreter.interessenvertretung .nein).darf = .nichtGeregelt ∧ (Vertreter.interessenvertretung .offen).darf = .offen ∧
    Vertreter.bevorrechteterVerband.berufungGenuegt = .besteht ∧ Vertreter.andererVerband.berufungGenuegt = .nichtGeregelt ∧ (Vertreter.interessenvertretung .ja).berufungGenuegt = .besteht ∧ [Auftretender.organ, .bediensteter, .parteienvertreter, .andere].map (·.genuegt) = [true, true, true, false] := by
  decide

/-- Was jemand im Insolvenzverfahren unternimmt. -/
inductive Schritt where
  /-- Einen Antrag stellen, eine Forderung anmelden, zur Tagsatzung kommen. -/
  | ersteInstanz
  /-- Ein Rechtsmittel erheben. -/
  | rechtsmittel
  /-- Auf ein Rechtsmittel antworten. -/
  | antwort
  deriving DecidableEq, Repr

/-- § 254 Abs 1 Z 6 mit § 253 Abs 3 Satz 4, RS0065204 und 8 Ob 101/26z: Muss ein Rechtsanwalt unterschreiben? `durchVerband`: Ein Verband oder eine Interessenvertretung handelt für den Gläubiger.
    * @key p253/abs3/satz4
    * @key p254/abs1/z6 -/
def anwaltNoetig (durchVerband : Bool) (s : Schritt) : Bool := durchVerband && s = .rechtsmittel

/-- Wer selbst handelt, braucht nie einen Anwalt. Der Verband braucht ihn nur, um ein Rechtsmittel zu erheben. -/
theorem io_verfahren_anwalt :
    [Schritt.ersteInstanz, .rechtsmittel, .antwort].map (anwaltNoetig false) = [false, false, false] ∧ [Schritt.ersteInstanz, .rechtsmittel, .antwort].map (anwaltNoetig true) = [false, true, false] := by
  decide

/-- Was jemand ansehen will. -/
inductive Unterlage where
  /-- Den Akt des Insolvenzgerichts. -/
  | insolvenzakt
  /-- Die Buchhaltung des Schuldners. -/
  | buchhaltung
  deriving DecidableEq, Repr

/-- § 253 Abs 3 Satz 5 mit OLG Wien 6 R 378/23m: Darf ein bevorrechteter Verband das ansehen, ohne eine Vollmacht zu zeigen und ohne ein rechtliches Interesse glaubhaft zu machen?
    * @key p253/abs3/satz5 -/
def Unterlage.verbandDarfEinsehen : Unterlage → Ausgang
  | .insolvenzakt => .besteht
  | .buchhaltung => .nichtGeregelt

/-- Den Akt ja. Die Buchhaltung gehört nicht dazu. -/
theorem io_verfahren_akteneinsicht : Unterlage.insolvenzakt.verbandDarfEinsehen = .besteht ∧ Unterlage.buchhaltung.verbandDarfEinsehen = .nichtGeregelt := by
  decide

/-! ## Anträge und Video (§ 254 Abs 2 und 3a) -/

/-- § 254 Abs 2 mit ErläutRV 1588 BlgNR XXV. GP: Kann man das mündlich zu Protokoll geben? Die Antwort auf ein Rechtsmittel nennt keine der Quellen.
    * @key p254/abs2/satz1
    * @nicht-modelliert p254/abs2/satz2: Belehrung und Protokoll wie vor dem Bezirksgericht (§§ 432, 435 ZPO).
    * @nicht-modelliert p254/abs3: Verhandlung nach § 59 EO.
    * @nicht-modelliert p254/abs4: Entscheidung ohne Verhandlung und zügige Bearbeitung.
    * @nicht-modelliert p254/abs5: Erhebung von Amts wegen, Auskunftspersonen.
    * @nicht-modelliert p254/abs6: Vollstreckbarkeit.
    * @nicht-modelliert p253/abs1: Entscheidung durch einen Einzelrichter. -/
def zuProtokoll : Schritt → Ausgang
  | .ersteInstanz => .besteht
  | .rechtsmittel => .ausgeschlossen
  | .antwort => .nichtGeregelt

/-- Den Privatkonkurs kann man mündlich bei Gericht beantragen. Den Rekurs muss man schreiben. -/
theorem io_verfahren_protokoll : zuProtokoll .ersteInstanz = .besteht ∧ zuProtokoll .rechtsmittel = .ausgeschlossen ∧ zuProtokoll .antwort = .nichtGeregelt := by
  decide

/-- Ein Termin, den das Gericht per Video abhalten will. -/
structure Videotermin where
  /-- Tag des Termins. -/
  tag : Datum
  /-- Es soll über einen Sanierungs- oder Zahlungsplan abgestimmt werden. -/
  abstimmung : Bool
  /-- Der Schuldner oder die Person, die vernommen wird, muss persönlich da sein, damit das Gericht richtig entscheiden kann. -/
  anwesenheitNoetig : Wertung
  /-- Video ist für das Verfahren günstiger. -/
  tunlich : Wertung
  /-- Die Technik ist da und reicht für ein ordentliches Verfahren. -/
  technik : Wertung
  deriving DecidableEq, Repr

/-- Wer per Video dabei sein soll. -/
inductive Zugeschaltet where
  /-- Der Schuldner. -/
  | schuldner
  /-- Jemand anderer, etwa ein Gläubiger. -/
  | andere
  deriving DecidableEq, Repr

/-- § 254 Abs 3a Satz 1 und 3 mit § 285: Kann das Gericht diese Person per Video zuschalten? Muss der Schuldner im Saal sein, ist es für andere `offen`. `none`: Der Termin liegt vor dem 14. Juli 2023.
    * @key p254/abs3a/satz1
    * @nicht-modelliert p254/abs3a/satz2: Die Parteien können Video nur anregen, nicht verlangen.
    * @key p254/abs3a/satz3
    * @key p285/t1 -/
def Videotermin.moeglich (v : Videotermin) (wer : Zugeschaltet) : Option Ausgang :=
  let entbehrlich := (Wertung.ofBool v.abstimmung).nicht.und v.anwesenheitNoetig.nicht
  if Datum.lt v.tag ⟨2023, 7, 14⟩ then none
  else some (befugnis ((v.tunlich.und v.technik).und (match wer, entbehrlich with
    | .andere, .nein => .offen
    | _, e => e)))

/-- Eine Prüfungstagsatzung am Montag, 10. Mai 2027, für die Video passt. -/
def pruefungstagsatzung : Videotermin := ⟨⟨2027, 5, 10⟩, false, .nein, .ja, .ja⟩

/-- Es geht, wenn alle drei Voraussetzungen da sind. Bei der Abstimmung über den Zahlungsplan muss der Schuldner im Saal sein; ob ein Gläubiger zugeschaltet werden darf, ist offen. -/
theorem io_verfahren_video :
    let v := pruefungstagsatzung
    [Zugeschaltet.schuldner, .andere].map v.moeglich = [some .besteht, some .besteht] ∧ [Zugeschaltet.schuldner, .andere].map ({ v with abstimmung := true }).moeglich = [some .ausgeschlossen, some .offen] ∧ [Zugeschaltet.schuldner, .andere].map ({ v with anwesenheitNoetig := .ja }).moeglich = [some .ausgeschlossen, some .offen] ∧ [Zugeschaltet.schuldner, .andere].map ({ v with anwesenheitNoetig := .offen }).moeglich = [some .offen, some .offen] ∧
    ({ v with tunlich := .nein }).moeglich .schuldner = some .ausgeschlossen ∧ ({ v with abstimmung := true, tunlich := .nein }).moeglich .andere = some .ausgeschlossen ∧ ({ v with technik := .offen }).moeglich .schuldner = some .offen ∧
    ({ v with tag := ⟨2023, 7, 14⟩ }).moeglich .schuldner = some .besteht ∧ ({ v with tag := ⟨2023, 7, 13⟩ }).moeglich .schuldner = none := by
  decide

/-- § 254 Abs 3a Satz 4 mit § 285: Darf ein Geladener statt per Video persönlich kommen? Eingabe ist der Tag, an dem er das dem Gericht schriftlich mitgeteilt hat; `none`, wenn gar nicht oder nur mündlich. Ergebnis `none`: Der Termin liegt vor dem 14. Juli 2023.
    * @key p254/abs3a/satz4 -/
def Videotermin.persoenlich (v : Videotermin) (angekuendigt : Option Datum) : Option Ausgang :=
  if Datum.lt v.tag ⟨2023, 7, 14⟩ then none
  else some (match angekuendigt with
    | none => .nichtGeregelt
    | some a => folgeWenn ((Fristfunktion.rueckwaerts.ende (argKalender .offen) (v.tag.toTag - 3)).rechtzeitig a.toTag))

/-- Termin am Montag, 10. Mai 2027: Letzter Tag ist Freitag, der 7. Termin am Mittwoch, dem 12.: Der dritte Tag davor ist ein Sonntag; sicher ist nur, wer bis Samstag schreibt. -/
theorem io_verfahren_persoenlich :
    let mittwoch := { pruefungstagsatzung with tag := ⟨2027, 5, 12⟩ }
    pruefungstagsatzung.persoenlich (some ⟨2027, 5, 7⟩) = some .besteht ∧ pruefungstagsatzung.persoenlich (some ⟨2027, 5, 8⟩) = some .nichtGeregelt ∧ pruefungstagsatzung.persoenlich none = some .nichtGeregelt ∧
    mittwoch.persoenlich (some ⟨2027, 5, 8⟩) = some .besteht ∧ mittwoch.persoenlich (some ⟨2027, 5, 9⟩) = some .offen ∧ mittwoch.persoenlich (some ⟨2027, 5, 10⟩) = some .nichtGeregelt ∧
    ({ pruefungstagsatzung with tag := ⟨2023, 7, 14⟩ }).persoenlich (some ⟨2023, 7, 11⟩) = some .besteht ∧ ({ pruefungstagsatzung with tag := ⟨2023, 7, 13⟩ }).persoenlich (some ⟨2023, 7, 10⟩) = none := by
  decide +kernel

end AustrianLawLean.IO.InsolvenzVerfahrensregeln
