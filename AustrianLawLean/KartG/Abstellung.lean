import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Verstöße abstellen und feststellen (§§ 6, 26, 27, 28, 28a KartG)

Fassung: RIS, Kartellgesetz 2005 (Gesetzesnummer `20004174`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 6 (`NOR40065791`), § 26 (`NOR40236034`), § 27 (`NOR40236035`), § 28 (`NOR40236036`), § 28a (`NOR40236054`).

* **Dauert ein Verstoß noch an,** muss das Kartellgericht ihn abstellen. Es darf dabei nur auftragen, was verhältnismäßig ist.
* **Ist er vorbei,** kann das Gericht ihn nur noch feststellen, und nur bei einem berechtigten Interesse. Wer Schadenersatz verlangen will, hat dieses Interesse seit 1. März 2013, außer es gibt schon eine Entscheidung oder ein Verfahren.
* **Zusagen:** Statt einen Verstoß abzustellen, kann das Gericht Zusagen der Unternehmen für bindend erklären.
* **Rache ist verboten:** Ein marktbeherrschendes Unternehmen darf niemanden deshalb nicht mehr beliefern, weil es ein Verfahren oder eine Beschwerde gegen den Missbrauch gibt.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm zu §§ 6, 26, 27, 28 und 28a (Justiz, VwGH, VfGH): Treffer nur zu §§ 26 und 28. 16 Ok 2/16 ist im Volltext gelesen, 16 Ok 13/08 und 16 Ok 8/08 in den Teilen zu §§ 26 und 28.

* **OGH RS0116044** (zu § 25 Abs 1 KartG 1988): »Nur ein aktuelles, im Zeitpunkt der Entscheidung noch andauerndes kartellrechtswidriges Verhalten« kann untersagt werden.
* **OGH RS0124464** (16 Ok 13/08): Ein Missbrauch kann auch dann noch abgestellt werden, wenn er selbst vorbei ist, seine Wirkungen aber »aufgrund des langfristigen Charakters der mit den Kunden des marktbeherrschenden Unternehmens abgeschlossenen Verträge noch andauern«.
* **OGH RS0124467:** Ein Interesse an der Feststellung besteht, »wenn die ernste Gefahr einer Wiederaufnahme der wettbewerbswidrigen Praxis besteht und deshalb eine Klarstellung der Rechtslage geboten erscheint«. Das Modell verlangt beides.
* **OGH RS0122739:** Das Interesse »kann bei einer Amtspartei angenommen werden«, wenn eine Geldbuße noch in Betracht kommt. Andere Antragsteller können sich darauf nicht berufen.
* **OGH RS0124142** (16 Ok 8/08, zur Fassung bis 28. Februar 2013): Mögliche zivilrechtliche Ansprüche allein genügten nicht.
* **OGH RS0130875** (16 Ok 2/16): »Auch für Feststellungen nach § 28 Abs 2 KartG ist ein rechtliches Interesse erforderlich.«
* **OGH RS0130405:** § 28 Abs 2 »bezieht sich nur auf den Bereich des KartellG«. Ob Art. 101 AEUV verletzt ist, kann danach nicht festgestellt werden.

**Materialien** (Auslegungshilfe): ErläutRV 926 BlgNR XXII. GP zu §§ 26 bis 28; ErläutRV 1804 BlgNR XXIV. GP zu § 28 Abs 1a; ErläutRV 951 BlgNR XXVII. GP zu §§ 26 bis 28a.

## Befunde

* **Wer zu spät kommt, bekommt nur eine Feststellung** (`kartg_abstellung_nur_laufend`).
* **Läuft schon ein Verfahren wegen des Verstoßes, genügt der Wunsch nach Schadenersatz nicht** (`kartg_feststellung_schadenersatz`).
* **Eine Firma aufzuspalten ist das letzte Mittel** (`kartg_strukturauftrag`).
* **Gebrochene Zusagen öffnen das Verfahren wieder** (`kartg_zusage_wiederaufnahme`).
* **Bei § 28 Abs 2 zählt nur dieses Gesetz** (`kartg_feststellung_sachverhalt`), nicht das Kartellrecht der EU.

## Auslegung

* **§ 26, Wirkungen dauern an:** Der OGH hat das für den Missbrauch entschieden. Für andere Verstöße antwortet das Modell `offen`.
* **§ 28 Abs 1a „auch“:** Die Liste nennt nur Beispiele (so auch 16 Ok 2/16). Andere Interessen sind Eingabe.
* **§ 28 Abs 1a Z 2:** Die Ausnahme „es sei denn“ bezieht das Modell nur auf den Schadenersatz, wie die Erläuterungen (ErläutRV 1804). Der Fall des Kronzeugen bleibt davon unberührt.
* **Kronzeuge vor dem 1. März 2013:** Ob ein Interesse auch ohne Abs 1a bestand, ist nicht belegt, daher `offen`.
* **§ 27, Ende und Wiederaufnahme:** Mit der Entscheidung über die Zusagen endet das Verfahren. Nimmt das Gericht es nach § 27 Abs 2 wieder auf, geht es weiter (`nachZusage`).
* **§ 28a:** Die Feststellung verlangt mehrere Voraussetzungen; dass der Markt mehrseitig und digital ist, ist Eingabe.

## Zeitlicher Bereich

* § 28 Abs 1a gilt für Verfahren, deren erster Antrag nach dem 28. Februar 2013 eingebracht wurde (§ 86 Abs 4).
* §§ 26 und 28 nennen Art. 101 und 102 AEUV ausdrücklich seit 10. September 2021. Nach den Erläuterungen konnte das Gericht solche Verstöße schon davor abstellen, aufgrund der Verordnung (EG) Nr. 1/2003.
* § 28a gilt seit 10. September 2021 (§ 86 Abs 11).

## Nicht modelliert

* Sachverhalte aus der Zeit vor dem 1. Jänner 2006 (KartG 1988, § 90 Z 3).
* Welche Aufträge verhältnismäßig sind und wann Zusagen genügen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 26, 27, 28, 28a KartG, OGH RS0116044, RS0124464, RS0124467, RS0122739, RS0124142, RS0130875, RS0130405 (Verbot von Vergeltung, Abstellung, Zusagen, Feststellungen) | `kartg_vergeltung`, `kartg_abstellung_nur_laufend`, `kartg_strukturauftrag`, `kartg_zusage`, `kartg_zusage_wiederaufnahme`, `kartg_zusage_beendet`, `kartg_feststellung_schadenersatz`, `kartg_feststellung_interesse`, `kartg_feststellung_sachverhalt`, `kartg_digitale_marktmacht`

namespace AustrianLawLean.KartG.Abstellung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Vergeltung (§ 6) -/

/-- § 6: Darf das marktbeherrschende Unternehmen die Belieferung oder Abnahme einstellen? `wegenVerfahren`: Anlass ist ein Verfahren zur Abstellung des Missbrauchs oder eine Beschwerde bei einer Amtspartei. `unmittelbarBetroffen`: Der Ausgeschlossene ist vom Missbrauch unmittelbar betroffen. `angemesseneBedingungen`: Er wäre zu angemessenen Bedingungen weiter Kunde oder Lieferant.
    * @key p6 -/
def vergeltung (wegenVerfahren unmittelbarBetroffen angemesseneBedingungen : Wertung) : Ausgang :=
  match und wegenVerfahren (und unmittelbarBetroffen angemesseneBedingungen) with
  | .ja => .ausgeschlossen
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- Der Händler hat sich bei der Wettbewerbsbehörde beschwert und wird deshalb nicht mehr beliefert: verboten. Will er nur zu unangemessenen Bedingungen weiterkaufen oder hat die Sperre einen anderen Grund, greift § 6 nicht. -/
theorem kartg_vergeltung :
    vergeltung .ja .ja .ja = .ausgeschlossen ∧ vergeltung .nein .ja .ja = .nichtGeregelt ∧ vergeltung .ja .nein .ja = .nichtGeregelt ∧ vergeltung .ja .ja .nein = .nichtGeregelt ∧ vergeltung .offen .ja .ja = .offen := by
  decide

/-! ## Abstellung (§ 26) -/

/-- Wogegen verstoßen wird: die Verbote des ersten Hauptstücks und das Kartellrecht der EU. -/
inductive Verbot where
  /-- § 1. -/
  | kartell
  /-- § 5. -/
  | missbrauch
  /-- § 6. -/
  | vergeltung
  /-- § 17: Durchführung eines Zusammenschlusses vor der Freigabe oder gegen Beschränkungen oder Auflagen. -/
  | durchfuehrung
  /-- Art. 101 oder 102 AEUV. -/
  | unionsrecht
  deriving DecidableEq, Repr

/-- Wie weit der Verstoß im Zeitpunkt der Entscheidung ist. -/
inductive Stand where
  /-- Er dauert an. -/
  | andauernd
  /-- Er ist beendet, wirkt aber durch langfristige Verträge weiter. -/
  | wirktWeiter
  /-- Er ist endgültig beendet. -/
  | beendet
  deriving DecidableEq, Repr

/-- § 26 Satz 1 Halbsatz 1: Muss das Kartellgericht den Verstoß abstellen? Den Antrag prüft `AntragUndVeroeffentlichung.antragsrecht`.
    * @key p26/t1/satz1 -/
def Stand.abstellen (s : Stand) (v : Verbot) : Ausgang :=
  match s, v with
  | .andauernd, _ => .besteht
  | .wirktWeiter, .missbrauch => .besteht
  | .wirktWeiter, _ => .offen
  | .beendet, _ => .ausgeschlossen

/-- Ein laufendes Kartell stellt das Gericht ab, ein endgültig beendetes nicht mehr. Hat ein marktbeherrschendes Unternehmen Kunden mit langen Verträgen gebunden, kann das Gericht auch danach noch eingreifen. -/
theorem kartg_abstellung_nur_laufend :
    (∀ v, Stand.andauernd.abstellen v = .besteht) ∧ (∀ v, Stand.beendet.abstellen v = .ausgeschlossen) ∧ Stand.wirktWeiter.abstellen .missbrauch = .besteht ∧ Stand.wirktWeiter.abstellen .kartell = .offen := by
  refine ⟨fun v => by cases v <;> rfl, fun v => by cases v <;> rfl, rfl, rfl⟩

/-- Was das Gericht aufträgt. -/
inductive Auftrag where
  /-- Ein bestimmtes Verhalten, zum Beispiel Verträge zu ändern. -/
  | verhalten
  /-- Eine Änderung der Unternehmensstruktur. `andereGleichWirksam`: Eine andere, gleich wirksame Maßnahme steht zur Verfügung. `andereBelastender`: Sie würde die Unternehmen stärker belasten. -/
  | struktur (andereGleichWirksam andereBelastender : Wertung)
  deriving DecidableEq, Repr

/-- § 26 Satz 1 Halbsatz 2, Satz 2: Darf das Gericht diesen Auftrag erteilen? `unverhaeltnismaessig`: gemessen am Verstoß.
    * @key p26/t1/satz1, p26/t1/satz2 -/
def Auftrag.erlaubt (a : Auftrag) (unverhaeltnismaessig : Wertung) : Ausgang :=
  let struktur : Wertung := match a with
    | .verhalten => .ja
    | .struktur andere belastender => oder (nicht andere) belastender
  match und (nicht unverhaeltnismaessig) struktur with
  | .ja => .besteht
  | .nein => .ausgeschlossen
  | .offen => .offen

/-- Reicht es, einen Vertrag zu ändern, darf das Gericht keinen Verkauf von Unternehmensteilen verlangen. Gibt es kein gleich wirksames Mittel oder wäre es für das Unternehmen schlimmer, darf es. Unverhältnismäßig darf kein Auftrag sein. -/
theorem kartg_strukturauftrag :
    (Auftrag.struktur .ja .nein).erlaubt .nein = .ausgeschlossen ∧ (Auftrag.struktur .nein .nein).erlaubt .nein = .besteht ∧ (Auftrag.struktur .ja .ja).erlaubt .nein = .besteht ∧ (Auftrag.struktur .offen .nein).erlaubt .nein = .offen ∧
    (Auftrag.struktur .nein .nein).erlaubt .ja = .ausgeschlossen ∧ Auftrag.verhalten.erlaubt .nein = .besteht ∧ Auftrag.verhalten.erlaubt .ja = .ausgeschlossen ∧ Auftrag.verhalten.erlaubt .offen = .offen := by
  decide

/-! ## Verpflichtungszusagen (§ 27) -/

/-- § 27 Abs 1: Kann das Gericht Zusagen für bindend erklären, statt den Verstoß abzustellen? `schliesstKuenftigeAus`: Es ist zu erwarten, dass die Zusagen künftige Verstöße ausschließen, auch nach den Stellungnahmen der Marktteilnehmer. Was danach mit dem Verfahren geschieht, rechnet `nachZusage`.
    * @key p27/abs1/satz1 -/
def zusageBindend (abstellen : Ausgang) (schliesstKuenftigeAus : Wertung) : Ausgang :=
  match abstellen with
  | .besteht => folgeWenn schliesstKuenftigeAus
  | .offen => if schliesstKuenftigeAus = .nein then .nichtGeregelt else .offen
  | r => r

/-- Reichen die Zusagen, um künftige Verstöße zu verhindern, kann das Gericht sie für bindend erklären, sonst nicht. Ist der Verstoß endgültig beendet, gibt es nichts abzustellen und auch keine Zusagen an dessen Stelle. -/
theorem kartg_zusage :
    zusageBindend (Stand.andauernd.abstellen .kartell) .ja = .besteht ∧ zusageBindend (Stand.andauernd.abstellen .kartell) .nein = .nichtGeregelt ∧ zusageBindend (Stand.andauernd.abstellen .kartell) .offen = .offen ∧ zusageBindend (Stand.beendet.abstellen .kartell) .ja = .ausgeschlossen ∧
    zusageBindend (Stand.wirktWeiter.abstellen .kartell) .ja = .offen ∧ zusageBindend (Stand.wirktWeiter.abstellen .kartell) .nein = .nichtGeregelt := by
  decide

/-- § 27 Abs 2: Muss das Gericht das Verfahren wieder aufnehmen?
    * @key p27/abs2/satz1, p27/abs2/z1, p27/abs2/z2, p27/abs2/z3 -/
def wiederaufnahme (verhaeltnisseWesentlichGeaendert zusageGebrochen angabenFalsch : Wertung) : Ausgang :=
  folgeWenn (oder verhaeltnisseWesentlichGeaendert (oder zusageGebrochen angabenFalsch))

/-- Jeder der drei Gründe genügt: Die Verhältnisse haben sich wesentlich geändert, eine Zusage wird nicht eingehalten oder die Angaben der Unternehmen waren falsch. -/
theorem kartg_zusage_wiederaufnahme :
    wiederaufnahme .ja .nein .nein = .besteht ∧ wiederaufnahme .nein .ja .nein = .besteht ∧ wiederaufnahme .nein .nein .ja = .besteht ∧ wiederaufnahme .nein .nein .nein = .nichtGeregelt ∧ wiederaufnahme .nein .offen .nein = .offen := by
  decide

/-- Wie es mit dem Verfahren über den Verstoß steht. -/
inductive Verfahren where
  /-- Es läuft. -/
  | laeuft
  /-- Es ist beendet. -/
  | beendet
  /-- Das Gericht muss es wieder aufnehmen. -/
  | wiederaufzunehmen
  /-- Ob es wieder aufzunehmen ist, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 27 Abs 1 Satz 2, Abs 2: Wie steht es um das Verfahren? `fuerBindendErklaert`: Das Gericht hat Zusagen für bindend erklärt. Damit ist das Verfahren beendet, solange kein Grund für die Wiederaufnahme besteht.
    * @key p27/abs1/satz2 -/
def nachZusage (fuerBindendErklaert : Bool) (wiederaufnahmegrund : Ausgang) : Verfahren :=
  if !fuerBindendErklaert then .laeuft else match wiederaufnahmegrund with
  | .besteht => .wiederaufzunehmen
  | .offen => .offen
  | _ => .beendet

/-- Erklärt das Gericht Zusagen für bindend, ist das Verfahren zu Ende. Hält das Unternehmen seine Zusage nicht ein, muss das Gericht es wieder aufnehmen. -/
theorem kartg_zusage_beendet :
    nachZusage true (wiederaufnahme .nein .nein .nein) = .beendet ∧ nachZusage true (wiederaufnahme .nein .ja .nein) = .wiederaufzunehmen ∧ nachZusage true (wiederaufnahme .nein .offen .nein) = .offen ∧ nachZusage false (wiederaufnahme .nein .nein .nein) = .laeuft := by
  decide

/-! ## Feststellungen (§ 28) -/

/-- Warum jemand den beendeten Verstoß feststellen lassen will. -/
inductive Interesse where
  /-- Abs 1a Z 1: Der Unternehmer hat Kronzeugenstatus. -/
  | kronzeuge
  /-- Abs 1a Z 2: um Schadenersatz geltend zu machen. `entschiedenOderAnhaengig`: Das Kartellgericht hat den Verstoß schon abgestellt, mit Geldbuße belegt oder festgestellt, oder ein solches Verfahren läuft. -/
  | schadenersatz (entschiedenOderAnhaengig : Bool)
  /-- Der Verstoß könnte wieder beginnen (RS0124467). `ernsteGefahr`: Die Gefahr ist ernst. `klarstellungGeboten`: Deshalb erscheint eine Klarstellung der Rechtslage geboten. -/
  | wiederholungsgefahr (ernsteGefahr klarstellungGeboten : Wertung)
  /-- Eine Geldbuße kommt noch in Betracht (RS0122739). `amtspartei`: Eine Amtspartei beantragt die Feststellung. `nochMoeglich`: Die Geldbuße ist noch möglich. -/
  | geldbusse (amtspartei : Bool) (nochMoeglich : Wertung)
  /-- Ein anderes Interesse. `berechtigt`: Ist es berechtigt? -/
  | anderes (berechtigt : Wertung)
  deriving DecidableEq, Repr

/-- § 28 Abs 1a: Ist das Interesse berechtigt? `antrag`: Tag, an dem der verfahrenseinleitende Antrag eingebracht wurde.
    * @key p28/abs1a/satz1, p28/abs1a/z1, p28/abs1a/z2 -/
def Interesse.berechtigt (i : Interesse) (antrag : KalenderTag) : Wertung :=
  let abs1a := (kt 2013 3 1).val.le antrag.val
  match i with
  | .kronzeuge => if abs1a then .ja else .offen
  | .schadenersatz entschieden => if abs1a && !entschieden then .ja else .nein
  | .wiederholungsgefahr gefahr geboten => und gefahr geboten
  | .geldbusse amtspartei moeglich => und (ofBool amtspartei) moeglich
  | .anderes w => w

/-- § 28 Abs 1: Muss das Kartellgericht den Verstoß feststellen? Nur, wenn er beendet ist und ein berechtigtes Interesse besteht. `none`: Der Antrag wäre vor dem Inkrafttreten des Gesetzes am 1. Jänner 2006.
    * @key p28/abs1 -/
def feststellung (beendet : Wertung) (i : Interesse) (antrag : KalenderTag) : Option Ausgang :=
  if antrag.val.lt (kt 2006 1 1).val then none else some (folgeWenn (und beendet (i.berechtigt antrag)))

/-- Ein Kunde will Schadenersatz für ein beendetes Kartell. Er kann es feststellen lassen, wenn er den Antrag ab 1. März 2013 stellt. Hat das Gericht schon eine Geldbuße verhängt oder läuft das Verfahren dazu, genügt sein Interesse am Schadenersatz nicht. -/
theorem kartg_feststellung_schadenersatz :
    feststellung .ja (.schadenersatz false) (kt 2013 3 1) = some .besteht ∧ feststellung .ja (.schadenersatz false) (kt 2013 2 28) = some .nichtGeregelt ∧ feststellung .ja (.schadenersatz true) (kt 2026 12 25) = some .nichtGeregelt ∧ feststellung .nein (.schadenersatz false) (kt 2026 12 25) = some .nichtGeregelt ∧ feststellung .ja (.schadenersatz false) (kt 2005 12 31) = none := by
  decide

/-- Beim Kronzeugen wird festgestellt, bei ernster Wiederholungsgefahr nur, wenn deshalb eine Klarstellung geboten ist. Dass noch eine Geldbuße möglich ist, hilft nur einer Amtspartei. Jedes andere Interesse muss für sich berechtigt sein. -/
theorem kartg_feststellung_interesse :
    feststellung .ja .kronzeuge (kt 2013 3 1) = some .besteht ∧ feststellung .ja .kronzeuge (kt 2013 2 28) = some .offen ∧ feststellung .ja (.wiederholungsgefahr .ja .ja) (kt 2006 1 1) = some .besteht ∧ feststellung .ja (.wiederholungsgefahr .ja .nein) (kt 2026 12 25) = some .nichtGeregelt ∧ feststellung .ja (.wiederholungsgefahr .nein .ja) (kt 2026 12 25) = some .nichtGeregelt ∧
    feststellung .ja (.geldbusse true .ja) (kt 2026 12 25) = some .besteht ∧ feststellung .ja (.geldbusse false .ja) (kt 2026 12 25) = some .nichtGeregelt ∧ feststellung .ja (.geldbusse true .nein) (kt 2026 12 25) = some .nichtGeregelt ∧
    feststellung .ja (.anderes .nein) (kt 2026 12 25) = some .nichtGeregelt ∧ feststellung .ja (.anderes .offen) (kt 2026 12 25) = some .offen ∧ feststellung .offen (.wiederholungsgefahr .ja .ja) (kt 2026 12 25) = some .offen := by
  decide

/-- § 28 Abs 2: Muss das Gericht feststellen, ob ein Sachverhalt diesem Gesetz unterliegt? `nurUnionsrecht`: Gefragt ist nur, ob Art. 101 AEUV oder eine Gruppenfreistellung der EU eingehalten ist. `konkret`: Es geht um einen konkreten Sachverhalt.
    * @key p28/abs2 -/
def feststellungSachverhalt (nurUnionsrecht : Bool) (konkret rechtlichesInteresse : Wertung) : Ausgang :=
  if nurUnionsrecht then .ausgeschlossen else folgeWenn (und konkret rechtlichesInteresse)

/-- Ein Unternehmen kann vorweg klären lassen, ob sein Vertrag unter das Kartellgesetz fällt, wenn es daran ein rechtliches Interesse hat. Ob der Vertrag gegen das Kartellrecht der EU verstößt, stellt das Gericht so nicht fest. -/
theorem kartg_feststellung_sachverhalt :
    feststellungSachverhalt false .ja .ja = .besteht ∧ feststellungSachverhalt false .ja .nein = .nichtGeregelt ∧ feststellungSachverhalt false .nein .ja = .nichtGeregelt ∧ feststellungSachverhalt false .ja .offen = .offen ∧ feststellungSachverhalt true .ja .ja = .ausgeschlossen := by
  decide

/-! ## Marktmacht auf digitalen Märkten (§ 28a) -/

/-- § 28a Satz 1: Muss das Gericht feststellen, dass ein Unternehmer auf einem mehrseitigen digitalen Markt marktbeherrschend ist? Ein Verstoß ist dafür nicht nötig. `none`: § 28a gilt erst seit 10. September 2021.
    * @key p28a/t1/satz1 -/
def feststellungDigital (tag : KalenderTag) (mehrseitigDigital marktbeherrschend berechtigtesInteresse : Wertung) : Option Ausgang :=
  if tag.val.lt (kt 2021 9 10).val then none else some (folgeWenn (und mehrseitigDigital (und marktbeherrschend berechtigtesInteresse)))

/-- § 28a Satz 2: Muss das Gericht später feststellen, dass die Marktbeherrschung nicht mehr besteht? Den Antrag stellt der betroffene Unternehmer. `fruehereFeststellung`: Das Gericht hat die Marktbeherrschung nach Satz 1 festgestellt; die Umstände müssen sich danach geändert haben. `none`: § 28a gilt erst seit 10. September 2021.
    * @key p28a/t1/satz2 -/
def feststellungBeendet (tag : KalenderTag) (fruehereFeststellung antragDesBetroffenen : Bool) (umstaendeGeaendert nochMarktbeherrschend : Wertung) : Option Ausgang :=
  if tag.val.lt (kt 2021 9 10).val then none else some (folgeWenn (und (ofBool (fruehereFeststellung && antragDesBetroffenen)) (und umstaendeGeaendert (nicht nochMarktbeherrschend))))

/-- Eine große Plattform kann als marktbeherrschend festgestellt werden, ohne dass sie etwas Verbotenes getan hat. Verliert sie danach ihre Stellung, kann sie das feststellen lassen. Ohne frühere Feststellung geht das nicht. -/
theorem kartg_digitale_marktmacht :
    feststellungDigital (kt 2021 9 10) .ja .ja .ja = some .besteht ∧ feststellungDigital (kt 2021 9 9) .ja .ja .ja = none ∧ feststellungDigital (kt 2026 12 25) .nein .ja .ja = some .nichtGeregelt ∧ feststellungDigital (kt 2026 12 25) .ja .nein .ja = some .nichtGeregelt ∧ feststellungDigital (kt 2026 12 25) .ja .ja .nein = some .nichtGeregelt ∧
    feststellungBeendet (kt 2026 12 25) true true .ja .nein = some .besteht ∧ feststellungBeendet (kt 2026 12 25) false true .ja .nein = some .nichtGeregelt ∧ feststellungBeendet (kt 2026 12 25) true false .ja .nein = some .nichtGeregelt ∧ feststellungBeendet (kt 2026 12 25) true true .ja .ja = some .nichtGeregelt ∧ feststellungBeendet (kt 2026 12 25) true true .nein .nein = some .nichtGeregelt ∧ feststellungBeendet (kt 2026 12 25) true true .ja .offen = some .offen ∧
    feststellungBeendet (kt 2021 9 10) true true .ja .nein = some .besteht ∧ feststellungBeendet (kt 2021 9 9) true true .ja .nein = none := by
  decide

end AustrianLawLean.KartG.Abstellung
