import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Rechnung des Insolvenzverwalters: legen, prüfen, bemängeln, genehmigen (§§ 121, 122 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 121 (`NOR40236964`), § 122 (`NOR40117953`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: Haftung des Verwalters (§ 81) in `IO.Verwalterpflichten`, Rekursfrist (§ 260) in `IO.Bekanntmachung` (`rekursRechtzeitig`), Entlohnung (§ 125) in `IO.Entlohnungsverfahren`.

* **§ 121 Abs 1:** Der Verwalter legt Rechnung „auf jedesmalige Anordnung des Insolvenzgerichts, spätestens aber bei Beendigung seiner Tätigkeit“.
* **§ 121 Abs 2:** Das Gericht prüft die Rechnung und lässt sie bei Bedarf richtigstellen oder ergänzen.
* **§ 121 Abs 3:** Zur Tagsatzung sind der Verwalter, sein Nachfolger, der Gläubigerausschuss, der Schuldner und „sämtliche Insolvenzgläubiger“ zu laden. Sie können „allfällige Bemängelungen bei der Tagsatzung oder vorher durch Schriftsatz“ vorbringen.
* **§ 122 Abs 1 und 2:** Das Gericht genehmigt, wenn „keine Bedenken bestehen und Bemängelungen nicht vorgebracht wurden“. Sonst entscheidet es nach Erhebungen „unter Ausschluss des Rechtsweges“.
* **§ 122 Abs 3:** Die Entscheidung wird öffentlich bekannt gemacht. Gläubiger werden nur verständigt, wenn eine Bemängelung Erfolg hatte; sonst nur die, deren Bemängelung verworfen wurde.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 121 2/7, § 122 1/6; VwGH und VfGH zur IO: je 0. Je Norm sind höchstens die 20 jüngsten Rechtssätze gelesen. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet. Im Volltext gelesen: 8 Ob 37/13v, 8 Ob 15/05x, 8 Ob 2014/96a, 8 Ob 2269/96a, 8 Ob 334/98w, 8 Ob 51/25w, OLG Innsbruck 1 R 144/26z, OLG Linz 2 R 17/25w.

* **OGH 8 Ob 37/13v, RS0128787** (2013): Auch Massegläubiger können die Genehmigung der Schlussrechnung bekämpfen, »wenn sie sich durch die Schlussrechnung (auch) in Individualansprüchen beschwert erachten«. **8 Ob 15/05x, RS0120252** (zur KO, 2005): Das gilt auch, wenn sie einen Schaden der ganzen Masse behaupten.
* **OGH 8 Ob 2014/96a, RS0099904** (zur KO, zuletzt 2001): Die Erben eines verstorbenen Verwalters müssen nicht Rechnung legen; »sie haben nur alle Unterlagen herauszugeben«. Der neue Verwalter erstellt einen Ersatzbericht, ohne für die übernommenen Unterlagen einzustehen.
* **OGH RS0065196** (zuletzt 2021): Der Schuldner hat kein Recht zu beantragen, dass der Verwalter Rechnung legt. Er kann es anregen (8 Ob 2014/96a).
* **OGH 8 Ob 2269/96a, RS0105981** (zur KO, 1996): Damals begann die Rekursfrist mit der Zustellung. Seit 1. Juli 2002 ist die Entscheidung öffentlich bekannt zu machen (§ 122 Abs 3); die Frist läuft ab dann (`IO.Bekanntmachung`).
* **OGH 8 Ob 334/98w** (zur KO, 2000): Ist das Verfahren rechtskräftig aufgehoben, ist »eine nachträgliche Nichtgenehmigung einer Schlußrechnung ausgeschlossen«. **OLG Linz 2 R 17/25w** (2025) weist deshalb einen Rekurs nur gegen die Genehmigung dann zurück. **OGH 8 Ob 51/25w** (2025) hat das offen gelassen.
* **OLG Innsbruck 1 R 144/26z** (2026): Wem die verworfene Bemängelung nicht zugestellt wurde, der kann damit die Aufhebung des Verfahrens nicht verhindern, wenn die Schlussrechnung rechtskräftig genehmigt ist.

**Materialien** (Auslegungshilfe): ErläutRV 988 BlgNR XXI. GP zu § 122: Die öffentliche Bekanntmachung soll die Zustellungen an einzelne Gläubiger verringern. ErläutRV 612 BlgNR XXIV. GP: Die frühere ‚Einigung‘ in der Tagsatzung wurde gestrichen, weil sie keine Bedeutung mehr hatte.

## Befunde

* **Die Rechnung kommt spätestens am Ende** (`io_rechnung_pflicht`), auf Anordnung des Gerichts auch früher und öfter.
* **Mitreden dürfen mehr Personen, als geladen werden** (`io_rechnung_beteiligte`): Massegläubiger nennt § 121 Abs 3 nicht, der OGH lässt sie aber zu.
* **Wer nichts bemängelt, erfährt das Ergebnis nur aus der Insolvenzdatei** (`io_rechnung_verstaendigung`).

## Auslegung

* **„Bemängelungen Folge gegeben“** (§ 122 Abs 3): Hatte auch nur eine Bemängelung Erfolg, sind nach dem Modell alle Gläubiger zu verständigen.
* **Massegläubiger** brauchen eine eigene Betroffenheit. Ob sie vorliegt, ist Eingabe (`Wertung`).

## Zeitlicher Bereich

* § 122 Abs 3 gilt für Entscheidungen des Gerichts über die Rechnung nach dem 30. Juni 2002, § 122 Abs 1 ohne die Einigung für Verfahren ab 1. Juli 2010 (§ 273 Abs 1, `NOR40118062`). Die Funktionen kennen diese Stichtage nicht.

## Nicht modelliert

* Inhalt der Rechnung und des Berichts, Prüfung durch Sachverständige, Buchführung nach Unternehmensrecht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 121, 122 IO (Rechnungslegung des Insolvenzverwalters, Bemängelung, Genehmigung, Verständigung), OGH 8 Ob 37/13v, 8 Ob 2014/96a | `io_rechnung_pflicht`, `io_rechnung_beteiligte`, `io_rechnung_erledigung`, `io_rechnung_verstaendigung`

namespace AustrianLawLean.IO.Rechnungslegung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Wer was vorlegen muss (§ 121 Abs 1) -/

/-- Wer für die Zeit eines Verwalters einstehen soll. -/
inductive Pflichtiger where
  /-- Der Verwalter selbst. `angeordnet`: Das Gericht verlangt eine Rechnung. `beendet`: Seine Tätigkeit ist beendet. -/
  | verwalter (angeordnet beendet : Bool)
  /-- Die Erben des verstorbenen Verwalters. -/
  | erben
  /-- Der neue Verwalter, für die Zeit seines verstorbenen Vorgängers. -/
  | nachfolger
  deriving DecidableEq, Repr

/-- Was er vorlegen muss. -/
inductive Pflicht where
  /-- Eine Rechnung, bei Bedarf mit Bericht. -/
  | rechnung
  /-- Einen Ersatzbericht, ohne Gewähr für die übernommenen Unterlagen. -/
  | ersatzbericht
  /-- Nur die Unterlagen. -/
  | unterlagen
  /-- Derzeit nichts. -/
  | nichts
  deriving DecidableEq, Repr

/-- § 121 Abs 1 und RS0099904.
    * @key p121/abs1
    * @nicht-modelliert p121/abs2/satz1: Prüfung und Verbesserung der Rechnung durch das Gericht.
    * @nicht-modelliert p121/abs2/satz2: Beiziehung von Sachverständigen oder Mitgliedern des Ausschusses. -/
def pflicht : Pflichtiger → Pflicht
  | .verwalter angeordnet beendet => if angeordnet || beendet then .rechnung else .nichts
  | .erben => .unterlagen
  | .nachfolger => .ersatzbericht

/-- Während des Verfahrens nur, wenn das Gericht es anordnet. -/
theorem io_rechnung_pflicht : pflicht (.verwalter true false) = .rechnung ∧ pflicht (.verwalter false true) = .rechnung ∧ pflicht (.verwalter false false) = .nichts ∧ pflicht .erben = .unterlagen ∧ pflicht .nachfolger = .ersatzbericht := by
  decide

/-! ## Tagsatzung (§ 121 Abs 3) -/

/-- Wer sich beteiligen will. -/
inductive Beteiligter where
  /-- Der Verwalter oder sein Nachfolger. -/
  | verwalter
  /-- Ein Mitglied des Gläubigerausschusses. -/
  | ausschussmitglied
  /-- Der Schuldner. -/
  | schuldner
  /-- Ein Insolvenzgläubiger. -/
  | insolvenzglaeubiger
  /-- Ein Massegläubiger. `betroffen`: Die Rechnung berührt seine Ansprüche oder schmälert die Masse zu seinem Nachteil. -/
  | masseglaeubiger (betroffen : Wertung)
  deriving DecidableEq, Repr

/-- § 121 Abs 3: Muss er zur Tagsatzung geladen werden?
    * @key p121/abs3 -/
def laden : Beteiligter → Ausgang
  | .masseglaeubiger _ => .nichtGeregelt
  | _ => .besteht

/-- § 121 Abs 3 mit 8 Ob 37/13v: Kann er die Rechnung bemängeln, in der Tagsatzung oder vorher schriftlich? Massegläubiger nennt § 121 nicht; zu nicht betroffenen gibt es daher keine Regel.
    * @key p121/abs3 -/
def bemaengeln : Beteiligter → Ausgang
  | .masseglaeubiger betroffen => folgeWenn betroffen
  | _ => .besteht

/-- Ein Lieferant mit offener Masseforderung wird nicht geladen, darf die Rechnung aber bemängeln. -/
theorem io_rechnung_beteiligte :
    laden .verwalter = .besteht ∧ laden .ausschussmitglied = .besteht ∧ laden .schuldner = .besteht ∧ laden .insolvenzglaeubiger = .besteht ∧ laden (.masseglaeubiger .ja) = .nichtGeregelt ∧
    bemaengeln .schuldner = .besteht ∧ bemaengeln .insolvenzglaeubiger = .besteht ∧ bemaengeln (.masseglaeubiger .ja) = .besteht ∧ bemaengeln (.masseglaeubiger .nein) = .nichtGeregelt ∧ bemaengeln (.masseglaeubiger .offen) = .offen := by
  decide

/-! ## Entscheidung (§ 122) -/

/-- Wie das Gericht vorgeht. -/
inductive Erledigung where
  /-- Es genehmigt. -/
  | genehmigen
  /-- Es erhebt und entscheidet dann selbst; der Rechtsweg ist ausgeschlossen. -/
  | nachErhebungen
  /-- Nicht geklärt, weil offen ist, ob Bedenken bestehen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 122 Abs 1 und 2: `bedenken`: Die Prüfung ergibt Bedenken. `bemaengelt`: Jemand hat eine Bemängelung vorgebracht.
    * @key p122/abs1
    * @key p122/abs2 -/
def erledigung (bedenken : Wertung) (bemaengelt : Bool) : Erledigung := match bedenken.oder (Wertung.ofBool bemaengelt) with
  | .nein => .genehmigen
  | .ja => .nachErhebungen
  | .offen => .offen

/-- Schon eine einzige Bemängelung löst Erhebungen aus. -/
theorem io_rechnung_erledigung : erledigung .nein false = .genehmigen ∧ erledigung .nein true = .nachErhebungen ∧ erledigung .ja false = .nachErhebungen ∧ erledigung .offen false = .offen ∧ erledigung .offen true = .nachErhebungen := by
  decide

/-- § 122 Abs 3 Satz 2 und 3: Wird ein Gläubiger einzeln verständigt? `erfolg`: Eine Bemängelung hatte Erfolg, seine oder eine fremde. `eigeneVerworfen`: Seine eigene wurde verworfen. Verwalter und Schuldner bekommen die Entscheidung immer.
    * @nicht-modelliert p122/abs3/satz1: Öffentliche Bekanntmachung und Zustellung an Verwalter und Schuldner.
    * @key p122/abs3/satz2
    * @key p122/abs3/satz3 -/
def verstaendigen (erfolg eigeneVerworfen : Bool) : Ausgang := if erfolg || eigeneVerworfen then .besteht else .ausgeschlossen

/-- Wer nichts vorgebracht hat, wird bei erfolglosen Bemängelungen nicht verständigt. -/
theorem io_rechnung_verstaendigung : verstaendigen true false = .besteht ∧ verstaendigen false true = .besteht ∧ verstaendigen false false = .ausgeschlossen := by
  decide

end AustrianLawLean.IO.Rechnungslegung
