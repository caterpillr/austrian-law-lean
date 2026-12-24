import AustrianLawLean.IO.Bekanntmachung

/-!
# Insolvenzdatei und Zustellung (§§ 255 bis 258a IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 255 (`NOR40118047`), § 256 (`NOR40194063`), § 257 (`NOR40194065`), § 258 (`NOR40118050`), § 258a (`NOR40236998`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: Löschung im Firmenbuch (§ 77a) und Beginn der Rekursfrist (§ 257 Abs 2, § 260 Abs 1) in `IO.Bekanntmachung`, Übergangsbestimmungen § 273 (`NOR40118062`), § 278 (`NOR40194075`), § 279 (`NOR40214130`), § 283 (`NOR40237003`).

* **§§ 255, 256 Abs 1:** Öffentlich bekannt gemacht wird in der Insolvenzdatei, einem Teil der Ediktsdatei im Internet.
* **§ 256 Abs 2:** Ein Jahr nach dem Ende ist das Verfahren dort nicht mehr zu sehen. Das Jahr zählt ab der Aufhebung, ab dem Ende der Zahlungsfrist im Plan, ab dem Ende der Überwachung oder ab dem Ende des Abschöpfungsverfahrens.
* **§ 256 Abs 3:** Wer seinen Sanierungs- oder Zahlungsplan erfüllt hat, kann beantragen, dass man das Verfahren „bereits dann nicht mehr“ sieht. Er muss die Erfüllung „urkundlich nachzuweisen“.
* **§ 256 Abs 4:** Wurde das Verfahren gar nicht eröffnet, weil das Geld für die Kosten fehlte oder die Gesellschaft kein Vermögen mehr hatte, verschwindet der Eintrag nach drei Jahren.
* **§ 257 Abs 3:** Gibt es ungewöhnlich viele Gläubiger, kann das Gericht auf die einzelnen Briefe verzichten.
* **§ 258:** Findet das Gericht keine Adresse, kann es einer Firma, die im Firmenbuch steht, über die Ediktsdatei zustellen, ohne einen Kurator zu bestellen.
* **§ 258a:** Dasselbe gilt, wenn eine Kapitalgesellschaft „keinen organschaftlichen Vertreter“ hat, etwa eine GmbH ohne Geschäftsführer. Hier wirkt die Zustellung „vier Wochen nach Aufnahme in die Ediktsdatei“. Die Gesellschafter werden benachrichtigt; alles Weitere geht an sie.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 255 2/9, § 256 1/0, § 257 7/16, §§ 258, 258a je 0 (zur KO §§ 173a, 174, 174a); VwGH: § 256 16, § 257 0/1; VfGH: § 257 1. Dazu Suche in den Entscheidungstexten. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet. Im Volltext gelesen: 8 Ob 100/20v, 8 Ob 127/23v, 8 Ob 43/25v, OLG Wien 6 R 162/25z, 6 R 94/25z, 6 R 137/24x, 11 R 26/26p, LG Feldkirch 2 R 304/14t. Vom VwGH sind die Rechtssätze gelesen.

* **OGH RS0105980** (zuletzt 2019): Ob einzeln zugestellt oder öffentlich bekannt gemacht wird, »bestimmt zwingend das Gesetz«.
* **OGH 8 Ob 127/23v** (2023): Auch ohne ausdrückliche Anordnung kann die Bekanntmachung vorgeschrieben sein, nämlich durch Analogie. Dort ging es um den Beschluss, mit dem die Eigenverwaltung entzogen wird.
* **OLG Wien 6 R 162/25z** (2025, nebenbei gesagt): Konnte jemand die Insolvenzdatei tatsächlich nicht einsehen, etwa in Haft, zählt nicht die Bekanntmachung, sondern der Tag, an dem er den Beschluss bekam. Dass jemand kein Deutsch kann, genügte dort nicht.
* **VwGH Ro 2020/04/0031** (2024): Ist die Insolvenz nicht mehr einzusehen, darf auch eine Kreditauskunftei die Daten daraus nicht weiter speichern; so nach dem Urteil des Europäischen Gerichtshofs C-26/22 und C-64/22. **Ra 2025/04/0137** (2026): Das gilt nicht für Daten über Zahlungen außerhalb der Insolvenzdatei; dort waren fünf Jahre ab der Erfüllung eines außergerichtlichen Ausgleichs zulässig.
* **LG Feldkirch 2 R 304/14t, RFE0100025** (2014): Nach der Aufhebung darf eine neue Adresse des Schuldners nicht mehr in die Insolvenzdatei.
* **OGH 8 Ob 43/25v** (2025): § 258a soll Verfahren über Gesellschaften ohne Führung beschleunigen. Er war dort nicht nötig, weil der Liquidator noch im Amt war.

**Materialien** (Auslegungshilfe): ErläutRV 612 BlgNR XXIV. GP zu § 256 Abs 3: Der Schuldner soll ‚bei vollständiger Erfüllung‘ die Löschung begehren können, um ‚Nachteilen im Geschäftsverkehr‘ zu entgehen. ErläutRV 1588 BlgNR XXV. GP zu § 258a: Früher war ein Notgeschäftsführer nötig, und die Kosten schreckten Gläubiger ab. ErläutRV 950 BlgNR XXVII. GP zu § 258a Abs 1a: Zuzustellen ist an alle Gesellschafter; ‚Die Rechtsmittelfrist wird mit der letzten Zustellung an einen Gesellschafter ausgelöst.‘

## Befunde

* **Nicht für immer im Internet** (`io_datei_dauer`): Nach einem Jahr ist Schluss, beim abgewiesenen Antrag erst nach drei.
* **Wer erfüllt hat, muss nicht warten** (`io_datei_erfuellt`), aber er muss den Antrag selbst stellen.
* **Das Abschöpfungsverfahren hat diesen kürzeren Weg nicht** (`io_datei_erfuellt`): § 256 Abs 3 nennt nur den Sanierungsplan und den Zahlungsplan.
* **Eine GmbH ohne Geschäftsführer entkommt dem Verfahren nicht** (`io_datei_ohne_vertreter`).

## Auslegung

* **Ein Jahr, drei Jahre:** bloßer Zeitablauf. Am Tag, der dem Anfangstag entspricht, ist das Jahr noch nicht um; ab dem Tag danach ist die Einsicht nicht mehr zu gewähren.
* **Unanfechtbar** (§ 256 Abs 3): Gegen den Beschluss über die Einsicht gibt es kein Rechtsmittel. Das Modell rechnet nur, ob der Antrag Erfolg hat.
* **Kreditauskunftei, solange man die Insolvenz noch sieht:** Darüber sagen die gelesenen Rechtssätze nichts Allgemeines: `offen`.
* **Vier Wochen** (§ 258a Abs 1): bloßer Zeitablauf, ohne Verschiebung am Wochenende. Der 28. Tag nach der Aufnahme ist der Tag der Zustellung.
* **Mehrere Gesellschafter:** Der Zeitpunkt der letzten Zustellung stammt aus den Materialien; im Gesetz steht er nicht.
* **Keine Gesellschafter bekannt:** Dann bleibt nach dem Zweck des Abs 1a nur die Ediktsdatei; so auch das Modell bei leerer Liste.

## Zeitlicher Bereich

* **§ 256 Abs 3:** für Anträge nach dem 30. Juni 2010 (§ 273 Abs 6); davor `none`.
* **§ 257 Abs 3:** Für Schuldner ohne Unternehmen gilt er nur, wenn das Verfahren nach dem 31. Oktober 2017 eröffnet wurde (§ 279 Abs 1; davor `NOR40118049`: „Insolvenzverfahren von Unternehmen“).
* **§ 258a:** für Anträge auf Eröffnung nach dem 15. Juli 2017 (§ 278 Abs 2), Abs 1a für solche nach dem 31. Juli 2021 (§ 283 Abs 8). Davor antworten die Funktionen `none`.
* **§ 256 Abs 4:** Der Fall der Vermögenslosigkeit zählt bei Beschlüssen nach dem 15. Juli 2017 (§ 278 Abs 4). Ältere Einträge sind längst verschwunden; das Modell fragt nicht danach.

## Nicht modelliert

* Welche Beschlüsse öffentlich bekannt zu machen sind, Berichtigung falscher Einträge, Schadenersatz und Löschung nach der Datenschutz-Grundverordnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 255, 256, 257, 258, 258a IO (Insolvenzdatei, Ende der Einsicht, Zustellung ohne Kurator, Gesellschaft ohne Vertreter), VwGH Ro 2020/04/0031, Ra 2025/04/0137, OGH 8 Ob 127/23v, OLG Wien 6 R 162/25z, LG Feldkirch 2 R 304/14t | `io_datei_dauer`, `io_datei_erfuellt`, `io_datei_auskunftei`, `io_datei_viele_glaeubiger`, `io_datei_keine_adresse`, `io_datei_edikt_loeschen`, `io_datei_ohne_vertreter`, `io_datei_benachrichtigen`, `io_datei_gesellschafter`

namespace AustrianLawLean.IO.Insolvenzdatei

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Wie lange man das Verfahren sieht (§ 256) -/

/-- Womit die Zeit bis zur Löschung zu laufen beginnt. -/
inductive Anfang where
  /-- Das Verfahren wurde nach § 123a, § 123b oder § 139 aufgehoben: kein Geld für die Kosten, Zustimmung der Gläubiger, Verteilung. -/
  | aufhebung
  /-- Die Zahlungsfrist im Sanierungsplan ist abgelaufen; er wird nicht überwacht. -/
  | sanierungsplanFrist
  /-- Die Überwachung des Sanierungsplans ist beendet oder eingestellt. -/
  | ueberwachungBeendet
  /-- Die Zahlungsfrist im Zahlungsplan ist abgelaufen. -/
  | zahlungsplanFrist
  /-- Das Abschöpfungsverfahren ist beendet oder vorzeitig eingestellt. -/
  | abschoepfungBeendet
  /-- Eingetragen wurde, dass das Verfahren nicht eröffnet wird, weil das Vermögen die Kosten nicht deckt oder die Gesellschaft keines mehr hat. -/
  | nichtEroeffnet
  deriving DecidableEq, Repr

/-- § 256 Abs 2 und 4: Nach wie vielen Jahren endet die Einsicht? -/
def Anfang.jahre : Anfang → Nat
  | .nichtEroeffnet => 3
  | .aufhebung | .sanierungsplanFrist | .ueberwachungBeendet | .zahlungsplanFrist | .abschoepfungBeendet => 1

/-- § 256 Abs 2 und 4: Sieht man das Verfahren am Tag `heute` noch? `tag`: Tag, an dem die Zeit zu laufen begann. Ein früherer Beschluss nach Abs 3 bleibt hier außer Betracht.
    * @key p256/abs2/satz1
    * @key p256/abs2/z1
    * @key p256/abs2/z2
    * @key p256/abs2/z3
    * @key p256/abs2/z4
    * @key p256/abs2/z5
    * @key p256/abs4
    * @nicht-modelliert p255/t1: Bekanntmachung durch Aufnahme in die Insolvenzdatei.
    * @nicht-modelliert p256/abs1: Die Insolvenzdatei ist Teil der Ediktsdatei. -/
def Anfang.sichtbar (a : Anfang) (tag heute : Datum) : Bool := Datum.le heute (tag.plusJahre a.jahre)

/-- Das Abschöpfungsverfahren endet am 1. März 2027: Bis 1. März 2028 sieht man es. Nach einem abgewiesenen Antrag dauert es bis 1. März 2030. -/
theorem io_datei_dauer :
    [Anfang.aufhebung, .sanierungsplanFrist, .ueberwachungBeendet, .zahlungsplanFrist, .abschoepfungBeendet].all (fun a => a.sichtbar ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ && !a.sichtbar ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩) = true ∧
    Anfang.nichtEroeffnet.sichtbar ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ = true ∧ Anfang.nichtEroeffnet.sichtbar ⟨2027, 3, 1⟩ ⟨2030, 3, 2⟩ = false := by
  decide

/-- Womit das Insolvenzverfahren zu Ende ging. -/
inductive Loesung where
  /-- Mit einem Sanierungs- oder Zahlungsplan. `rechtskraeftig`: Die Bestätigung ist rechtskräftig. `erfuellt`: Alles, was er vorsieht, ist gezahlt. `urkunden`: Der Schuldner weist das mit Urkunden nach, etwa Zahlungsbelegen. -/
  | plan (rechtskraeftig : Bool) (erfuellt : Wertung) (urkunden : Bool)
  /-- Mit einem Abschöpfungsverfahren. -/
  | abschoepfung
  deriving DecidableEq, Repr

/-- § 256 Abs 3 mit § 273 Abs 6: Endet die Einsicht schon vorher, wenn der Schuldner es beantragt? `none`: Der Antrag kam vor dem 1. Juli 2010.
    * @key p256/abs3/satz1
    * @key p256/abs3/satz2
    * @nicht-modelliert p256/abs3/satz3: Sachverständiger auf Kosten des Schuldners.
    * @nicht-modelliert p256/abs3/satz4: Der Beschluss ist unanfechtbar. -/
def Loesung.vorzeitig (antrag : Datum) (l : Loesung) : Option Ausgang :=
  if Datum.lt antrag ⟨2010, 7, 1⟩ then none
  else some (match l with
    | .plan rechtskraeftig erfuellt urkunden => befugnis ((Wertung.ofBool (rechtskraeftig && urkunden)).und erfuellt)
    | .abschoepfung => .nichtGeregelt)

/-- Der Zahlungsplan ist ganz bezahlt, die Belege liegen bei: Das Gericht nimmt das Verfahren heraus. Ohne Belege oder mit offenen Raten nicht. -/
theorem io_datei_erfuellt :
    let v := Loesung.vorzeitig ⟨2027, 3, 1⟩
    v (.plan true .ja true) = some .besteht ∧ v (.plan true .nein true) = some .ausgeschlossen ∧ v (.plan true .ja false) = some .ausgeschlossen ∧ v (.plan false .ja true) = some .ausgeschlossen ∧ v (.plan true .offen true) = some .offen ∧ v .abschoepfung = some .nichtGeregelt ∧
    Loesung.vorzeitig ⟨2010, 7, 1⟩ (.plan true .ja true) = some .besteht ∧ Loesung.vorzeitig ⟨2010, 6, 30⟩ (.plan true .ja true) = none := by
  decide

/-- Daten, die eine Kreditauskunftei gespeichert hat. -/
inductive Datenquelle where
  /-- Aus der Insolvenzdatei. `nochSichtbar`: Man kann das Verfahren dort noch einsehen. -/
  | insolvenzdatei (nochSichtbar : Bool)
  /-- Von woanders, etwa von der Bank über einen außergerichtlichen Ausgleich. -/
  | andere
  deriving DecidableEq, Repr

/-- VwGH Ro 2020/04/0031 und Ra 2025/04/0137: Darf sie die Daten weiter speichern? `nichtGeregelt`: § 256 gibt dafür nichts her, es kommt auf eine Abwägung nach der Datenschutz-Grundverordnung an. -/
def Datenquelle.speichern : Datenquelle → Ausgang
  | .insolvenzdatei true => .offen
  | .insolvenzdatei false => .ausgeschlossen
  | .andere => .nichtGeregelt

/-- Ein Jahr nach dem Ende des Abschöpfungsverfahrens muss auch die Auskunftei löschen. Für Daten der Bank gilt das nicht. -/
theorem io_datei_auskunftei :
    (Datenquelle.insolvenzdatei (Anfang.abschoepfungBeendet.sichtbar ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩)).speichern = .ausgeschlossen ∧ (Datenquelle.insolvenzdatei (Anfang.abschoepfungBeendet.sichtbar ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩)).speichern = .offen ∧ Datenquelle.andere.speichern = .nichtGeregelt := by
  decide

/-! ## Zustellung (§§ 257, 258) -/

/-- § 257 Abs 3 mit § 279 Abs 1: Muss das Gericht dem einzelnen Gläubiger ein Schriftstück schicken, dessen Zustellung vorgeschrieben ist? `eroeffnung`: Tag der Eröffnung. `unternehmen`: Der Schuldner betreibt ein Unternehmen. `vieleGlaeubiger`: Es gibt ungewöhnlich viele. `inhaltBekannt`: Der wesentliche Inhalt ist öffentlich bekannt gemacht. `entscheidungVerlangt`: Es ist eine Entscheidung, und der Gläubiger verlangt eine Ausfertigung.
    * @nicht-modelliert p257/abs1: Verständigung durch Umlaufschreiben.
    * @key p257/abs3
    * @key p279/abs1 -/
def einzelnZustellen (eroeffnung : Datum) (unternehmen : Bool) (vieleGlaeubiger : Wertung) (inhaltBekannt entscheidungVerlangt : Bool) : Ausgang :=
  if (Datum.lt eroeffnung ⟨2017, 11, 1⟩ && !unternehmen) || !inhaltBekannt || entscheidungVerlangt then .besteht
  else match vieleGlaeubiger with
    | .ja => .nichtGeregelt
    | .nein => .besteht
    | .offen => .offen

/-- Bei Tausenden Gläubigern kann das Gericht auf Briefe verzichten. Wer eine Entscheidung verlangt, bekommt sie trotzdem. -/
theorem io_datei_viele_glaeubiger :
    let z := einzelnZustellen ⟨2027, 3, 1⟩ false
    z .ja true false = .nichtGeregelt ∧ z .ja true true = .besteht ∧ z .ja false false = .besteht ∧ z .nein true false = .besteht ∧ z .offen true false = .offen ∧
    einzelnZustellen ⟨2017, 11, 1⟩ false .ja true false = .nichtGeregelt ∧ einzelnZustellen ⟨2017, 10, 31⟩ false .ja true false = .besteht ∧ einzelnZustellen ⟨2017, 10, 31⟩ true .ja true false = .nichtGeregelt := by
  decide

/-- § 258 Abs 1 Satz 1: Kann das Gericht ohne Kurator über die Ediktsdatei zustellen? `imFirmenbuch`: Der Empfänger ist dort eingetragen oder ein Organ eines solchen Rechtsträgers. `adresseFeststellbar`: Eine Abgabestelle lässt sich feststellen.
    * @key p258/abs1/satz1
    * @nicht-modelliert p258/abs1/satz2: Weitere Zustellungen auf demselben Weg.
    * @nicht-modelliert p258/abs1/satz3: Hinweis darauf in der Bekanntmachung.
    * @nicht-modelliert p258/abs2/satz1: Bei Beschlüssen, die in der Insolvenzdatei stehen, kann die Aufnahme in die Ediktsdatei entfallen.
    * @nicht-modelliert p258/abs2/satz2: Hinweis auf die Insolvenzdatei. -/
def ueberEdiktsdatei (imFirmenbuch : Bool) (adresseFeststellbar : Wertung) : Ausgang :=
  if imFirmenbuch then befugnis adresseFeststellbar.nicht else .nichtGeregelt

/-- Eine GmbH, deren Büro leer steht und deren Geschäftsführer unauffindbar ist: ja. Für eine Privatperson gilt die Regel nicht. -/
theorem io_datei_keine_adresse : ueberEdiktsdatei true .nein = .besteht ∧ ueberEdiktsdatei true .ja = .ausgeschlossen ∧ ueberEdiktsdatei true .offen = .offen ∧ ueberEdiktsdatei false .nein = .nichtGeregelt := by
  decide

/-- § 258 Abs 3: Sind die Daten aus der Ediktsdatei zu löschen? `insolvenzdatei`: `none`, wenn das Verfahren nicht in der Insolvenzdatei steht; sonst, ob man es dort noch einsehen kann. `eintragung`: Tag der Eintragung in die Ediktsdatei.
    * @key p258/abs3 -/
def ediktLoeschen (insolvenzdatei : Option Bool) (eintragung heute : Datum) : Bool := match insolvenzdatei with
  | some sichtbar => !sichtbar
  | none => Datum.lt (eintragung.plusJahre 1) heute

/-- Beide Einträge verschwinden zugleich. Steht das Verfahren nicht in der Insolvenzdatei, dauert es ein Jahr. -/
theorem io_datei_edikt_loeschen :
    ediktLoeschen (some true) ⟨2027, 3, 1⟩ ⟨2029, 1, 1⟩ = false ∧ ediktLoeschen (some false) ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = true ∧ ediktLoeschen none ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = false ∧ ediktLoeschen none ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ = true := by
  decide

/-! ## Gesellschaft ohne Vertreter (§ 258a) -/

/-- Die Rechtsform einer Gesellschaft ohne organschaftlichen Vertreter. -/
inductive Gesellschaft where
  /-- GmbH oder Flexible Kapitalgesellschaft. -/
  | gmbh
  /-- Aktiengesellschaft. -/
  | aktiengesellschaft
  /-- Keine Kapitalgesellschaft, etwa eine OG oder ein Verein. -/
  | andere
  deriving DecidableEq, Repr

/-- § 258a Abs 1 mit § 278 Abs 2: Ab welchem Tag ist der Gesellschaft der Eröffnungsantrag zugestellt, wenn das Gericht ihn am Tag `aufnahme` in die Ediktsdatei stellt? Äußeres `none`: Der Antrag auf Eröffnung kam vor dem 16. Juli 2017. Inneres `none`: § 258a gilt für diese Rechtsform nicht.
    * @key p258a/abs1/satz1
    * @nicht-modelliert p258a/abs1/satz2: Hinweis, wohin weitere Zustellungen gehen.
    * @nicht-modelliert p258a/abs1/satz4: Scheitert die Benachrichtigung, geht das Verfahren weiter.
    * @key p258a/abs1/satz5 -/
def Gesellschaft.zustellungAm (g : Gesellschaft) (antrag aufnahme : Datum) : Option (Option Datum) :=
  if Datum.lt antrag ⟨2017, 7, 16⟩ then none
  else some (if g = .andere then none else some (aufnahme.plusTage 28))

/-- Der einzige Geschäftsführer ist zurückgetreten. Am 1. März 2027 steht der Antrag in der Ediktsdatei, am 29. März gilt er als zugestellt. -/
theorem io_datei_ohne_vertreter :
    Gesellschaft.gmbh.zustellungAm ⟨2027, 2, 15⟩ ⟨2027, 3, 1⟩ = some (some ⟨2027, 3, 29⟩) ∧ Gesellschaft.aktiengesellschaft.zustellungAm ⟨2027, 2, 15⟩ ⟨2027, 3, 1⟩ = some (some ⟨2027, 3, 29⟩) ∧ Gesellschaft.andere.zustellungAm ⟨2027, 2, 15⟩ ⟨2027, 3, 1⟩ = some none ∧
    Gesellschaft.gmbh.zustellungAm ⟨2017, 7, 16⟩ ⟨2017, 8, 1⟩ = some (some ⟨2017, 8, 29⟩) ∧ Gesellschaft.gmbh.zustellungAm ⟨2017, 7, 15⟩ ⟨2017, 8, 1⟩ = none := by
  decide +kernel

/-- Jemand, der mit der Gesellschaft zu tun hat. -/
inductive Beteiligter where
  /-- Ein Gesellschafter. Bei der Aktiengesellschaft: ein Aktionär, der nicht der einzige ist. -/
  | gesellschafter
  /-- Wem alle Aktien gehören, wenn das im Firmenbuch steht. -/
  | alleinaktionaer
  /-- Ein Mitglied von Vorstand oder Aufsichtsrat, das zuletzt im Firmenbuch eingetragen war oder noch ist. -/
  | organmitglied
  deriving DecidableEq, Repr

/-- § 258a Abs 1 Satz 3 und Abs 2: Muss das Gericht ihn benachrichtigen?
    * @key p258a/abs1/satz3
    * @key p258a/abs2/satz1
    * @key p258a/abs2/satz2 -/
def Gesellschaft.benachrichtigen : Gesellschaft → Beteiligter → Ausgang
  | .gmbh, .gesellschafter | .aktiengesellschaft, .alleinaktionaer | .aktiengesellschaft, .organmitglied => .besteht
  | _, _ => .nichtGeregelt

/-- Bei der GmbH alle Gesellschafter, bei der Aktiengesellschaft Vorstand und Aufsichtsrat und wer alle Aktien hat, nicht jeder Aktionär. -/
theorem io_datei_benachrichtigen :
    [Beteiligter.gesellschafter, .alleinaktionaer, .organmitglied].map Gesellschaft.gmbh.benachrichtigen = [.besteht, .nichtGeregelt, .nichtGeregelt] ∧ [Beteiligter.gesellschafter, .alleinaktionaer, .organmitglied].map Gesellschaft.aktiengesellschaft.benachrichtigen = [.nichtGeregelt, .besteht, .besteht] ∧ Gesellschaft.andere.benachrichtigen .gesellschafter = .nichtGeregelt := by
  decide

/-- Wie ein späterer Beschluss der GmbH ohne Vertreter zugestellt wurde. -/
structure SpaetereZustellung where
  /-- Tag der Bekanntmachung in der Insolvenzdatei; `none`, wenn sie für diesen Beschluss nicht vorgeschrieben ist. Hat das Gericht eine vorgeschriebene vergessen, gilt die Funktion nicht, siehe `Bekanntmachung.rekursRechtzeitig`. -/
  insolvenzdatei : Option Datum
  /-- Für jeden Gesellschafter der Tag, an dem ihm zugestellt wurde; `none`, wenn er an der letzten bekannten Anschrift keine Abgabestelle oder selbst keinen Vertreter hat. -/
  gesellschafter : List (Option Datum)
  /-- Tag der Aufnahme in die Ediktsdatei. -/
  ediktsdatei : Option Datum
  deriving DecidableEq, Repr

/-- Der spätere von zwei Tagen. -/
def spaeter (a b : Datum) : Datum := if Datum.le a b then b else a

/-- § 258a Abs 1a mit § 257 Abs 2, § 283 Abs 8 und ErläutRV 950 BlgNR XXVII. GP: Seit wann ist der Beschluss der Gesellschaft zugestellt? Äußeres `none`: Der Antrag auf Eröffnung kam vor dem 1. August 2021. Inneres `none`: noch nicht. Sind alle Gesellschafter erreichbar, zählt die letzte Zustellung, sonst die Ediktsdatei.
    * @key p258a/abs1a/satz1
    * @key p258a/abs1a/satz2 -/
def SpaetereZustellung.bewirktAm (s : SpaetereZustellung) (antrag : Datum) : Option (Option Datum) :=
  if Datum.lt antrag ⟨2021, 8, 1⟩ then none
  else some (match s.insolvenzdatei with
    | some b => some b
    | none => match s.gesellschafter with
      | [] => s.ediktsdatei
      | erster :: rest => if (erster :: rest).all (·.isSome) then rest.foldl (fun a b => a.bind fun x => b.map (spaeter x)) erster else s.ediktsdatei)

/-- Drei Gesellschafter bekommen den Beschluss am 5., 9. und 7. April: Der 9. zählt. Ist einer unbekannt verzogen, zählt die Ediktsdatei. Steht der Beschluss in der Insolvenzdatei, zählt immer dieser Tag. -/
theorem io_datei_gesellschafter :
    let alle : SpaetereZustellung := ⟨none, [some ⟨2027, 4, 5⟩, some ⟨2027, 4, 9⟩, some ⟨2027, 4, 7⟩], none⟩
    let b := fun (s : SpaetereZustellung) => s.bewirktAm ⟨2027, 2, 15⟩
    b alle = some (some ⟨2027, 4, 9⟩) ∧ b { alle with gesellschafter := [some ⟨2027, 4, 5⟩, none], ediktsdatei := some ⟨2027, 4, 20⟩ } = some (some ⟨2027, 4, 20⟩) ∧ b { alle with gesellschafter := [none, some ⟨2027, 4, 5⟩] } = some none ∧ b { alle with gesellschafter := [], ediktsdatei := some ⟨2027, 4, 20⟩ } = some (some ⟨2027, 4, 20⟩) ∧ b { alle with insolvenzdatei := some ⟨2027, 4, 2⟩ } = some (some ⟨2027, 4, 2⟩) ∧
    alle.bewirktAm ⟨2021, 8, 1⟩ = some (some ⟨2027, 4, 9⟩) ∧ alle.bewirktAm ⟨2021, 7, 31⟩ = none := by
  decide

end AustrianLawLean.IO.Insolvenzdatei
