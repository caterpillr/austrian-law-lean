import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.AussStrG.Geltung

/-!
# Einleitung, Eingaben und Todesfallaufnahme (§§ 143 bis 146 AußStrG)

Einleitung von Amts wegen und auf Antrag, die richtige Stelle für Eingaben, die Todesfallaufnahme, die Erhebungen und die Sicherheit dabei.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 143 (`NOR40173146`), § 144 (`NOR40046772`), § 145 (`NOR40173147`), § 145a (`NOR40192642`), § 146 (`NOR40271290`). Gilt ab: § 143 Abs 2, § 145, § 145a, § 146 Abs 4 je nach Übergangsregel (`AussStrG.Geltung`): § 143 Abs 2 Todesfälle ab 17. August 2015; § 145a Abs 1 und 2 für Verfahren, die nach dem 31. Dezember 2016 anhängig wurden, Abs 3 für Handlungen ab dem 1. Juli 2018 in einem dann anhängigen Verfahren, auch einem früher begonnenen (§ 207m Abs 1); § 146 Abs 4 seit 1. September 2025 (davor die frühere Fassung).

Vorfassungen, mit denen verglichen wurde: § 143 (`NOR40046771`), § 145 (`NOR40046773`), § 145a (`NOR40173166`), § 146 (`NOR40046774`), § 146 (`NOR40173148`).

Zitate:
* **§ 143 AußStrG:**
  * § 143 Abs 1: „Das Verlassenschaftsverfahren ist von Amts wegen einzuleiten, sobald ein Todesfall durch eine öffentliche Urkunde oder sonst auf unzweifelhafte Weise bekannt wird.“
  * § 143 Abs 2 Satz 1: „Befindet sich die Verlassenschaft ausschließlich im Ausland oder besteht für bewegliches Vermögen im Inland die Abhandlungszuständigkeit nach Art. 10 Abs. 2 oder Art. 11 der Verordnung (EU) Nr. 650/2012 über die Zuständigkeit, das anzuwendende Recht, die Anerkennung und Vollstreckung öffentlicher Urkunden in Erbsachen sowie zur Einführung eines Europäischen Nachlasszeugnisses (im Folgenden: EuErbVO), ABl. Nr. L vom 27.7.2012 S. 107, so ist die Abhandlung nur auf Antrag einer Partei einzuleiten, die ihre Erbenstellung bescheinigt.“
  * § 143 Abs 2 Satz 2: „Ergibt sich, dass dem Antragsteller keine Erbberechtigung zukommt und ist das Verfahren nicht auf Grund anderer Anträge fortzusetzen, so ist es mit Beschluss einzustellen.“
* **§ 144 AußStrG:**
  * § 144 Abs 1: „Eingaben im Verlassenschaftsverfahren sind - außer bei schriftlicher Abhandlungspflege (§ 3 GKoärG) - an den Gerichtskommissär zu richten, doch gelten sie auch dann als rechtzeitig, wenn sie innerhalb der Frist an das Gericht statt an den Gerichtskommissär gerichtet worden sind.“
  * § 144 Abs 2 Satz 1: „Rechtsmittel, Rechtsmittelbeantwortungen und sonstige Anbringen, die auf eine Entscheidung durch das Gericht zielen, sind an das Gericht zu richten.“
  * § 144 Abs 2 Satz 2: „Solches Anbringen gilt auch dann als rechtzeitig, wenn es innerhalb der Frist statt an das Gericht an den Gerichtskommissär gerichtet worden ist.“
  * § 144 Abs 3: „Der Gerichtskommissär hat den Akt unverzüglich dem Gericht vorzulegen, wenn es dies verlangt oder eine Entscheidung des Gerichtes erforderlich ist.“
* **§ 145 AußStrG:**
  * § 145 Abs 1 Satz 1: „Der Gerichtskommissär (§ 2 GKoärG) hat die Todesfallaufnahme zu errichten.“
  * § 145 Abs 1 Satz 2: „Dazu hat er alle Umstände zu erheben, die für die Verlassenschaftsabhandlung und allfällige pflegschaftsgerichtliche Maßnahmen erforderlich sind.“
  * § 145 Abs 2 Satz 1: „Die Todesfallaufnahme hat zu umfassen:“
  * § 145 Abs 2 Z 1: „Vor- und Familiennamen, Familienstand, Staatsangehörigkeit, Beschäftigung, Tag und Ort der Geburt und des Todes des Verstorbenen, seinen letzten Wohnsitz oder gewöhnlichen Aufenthaltsort und alle übrigen für die Zuständigkeit erheblichen Umstände;“
  * § 145 Abs 2 Z 2: „das hinterlassene Vermögen samt Rechten und Verbindlichkeiten;“
  * § 145 Abs 2 Z 3: „die Begräbniskosten und die Person, die sie allenfalls vorgestreckt hat;“
  * § 145 Abs 2 Z 4: „die Urkunden über letztwillige Anordnungen (Testamente, sonstige letztwillige Verfügungen) und deren Widerruf, Vermächtnis-, Erb- und Pflichtteilsverträge, Erb- und Pflichtteilsverzichtsverträge und deren Aufhebung sowie den Vor- und Familiennamen und die Anschrift der Zeugen mündlicher letztwilliger Verfügungen;“
  * § 145 Abs 2 Z 5: „Vor- und Familiennamen, Anschrift und Tag der Geburt der gesetzlichen und der auf Grund einer letztwilligen Verfügung berufenen Erben;“
  * § 145 Abs 2 Z 6: „Vor- und Familiennamen, Anschrift und Tag der Geburt derjenigen, deren gesetzlicher Vertreter der Verstorbene war.“
* **§ 145a AußStrG:**
  * § 145a Abs 1 Satz 1: „Umfang und Wert des hinterlassenen Vermögens sind auf einfache Weise und ohne weitwendige Erhebungen, tunlichst ohne Beiziehung eines Sachverständigen, zu ermitteln.“
  * § 145a Abs 1 Satz 2: „Dies kann insbesondere auf folgende Weise erfolgen:“
  * § 145a Abs 1 Z 1: „durch Befragung von Auskunftspersonen;“
  * § 145a Abs 1 Z 2: „durch Abfragen im Grundbuch und Firmenbuch und, soweit erforderlich, in anderen öffentlichen Registern und Datenbanken.“
  * § 145a Abs 2: „Der Gerichtskommissär hat eine Abfrage des Österreichischen Zentralen Testamentsregisters und des Testamentsregisters der österreichischen Rechtsanwälte durchzuführen und das Ergebnis zu dokumentieren.“
  * § 145a Abs 3: „Der Gerichtskommissär hat die Beendigung einer Vorsorgevollmacht oder Erwachsenenvertretung, die im Österreichischen Zentralen Vertretungsverzeichnis für den Verstorbenen, sei es als Vertretener oder Vertreter, eingetragen ist, zu registrieren.“
* **§ 146 AußStrG:**
  * § 146 Abs 1 Satz 1: „Der Gerichtskommissär kann zum Zweck der Erhebungen die Wohnung, das Geschäftslokal und Schrankfächer des Verstorbenen, seine Schränke und sonstigen Behältnisse schonend öffnen.“
  * § 146 Abs 1 Satz 2: „Dazu sind zwei volljährige Personen, vorzugsweise Angehörige, Mitbewohner oder Nachbarn des Verstorbenen, als Vertrauenspersonen beizuziehen; diese sind zur Hilfeleistung verpflichtet.“
  * § 146 Abs 2: „Findet der Gerichtskommissär Fremdgelder, Kassenschlüssel, Schriftstücke oder Akten, die sich auf die Tätigkeit des Verstorbenen im öffentlichen Dienst beziehen, so hat er diese ohne nähere Einsicht sicherzustellen und der Dienstbehörde zu übergeben.“
  * § 146 Abs 3: „Der Gerichtskommissär hat den Tod von Personen, die aus öffentlichen Kassen fortlaufende Zahlungen erhalten haben, der auszahlenden Stelle unverzüglich zu melden, wenn diese nicht schon offenkundig Kenntnis davon hat.“
  * § 146 Abs 4: „Unterlag der Verstorbene einer gesetzlichen Geheimhaltungspflicht, so ist der Gerichtskommissär verpflichtet, alles zu unterlassen, was die dadurch geschützten Geheimhaltungsinteressen beeinträchtigen oder gefährden könnte.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz (Rechtssätze, alle Treffer): § 143 (2), § 144 (2), § 145 (142), § 145a (0), § 146 (1). VfGH zu § 143 und § 145: keine Treffer. VwGH nicht abgefragt.

* § 143, OGH **RS0121471** (`ECLI:AT:OGH0002:2006:RS0121471`, 1Ob202/06x; 2018-03-22): »Die Übergangsbestimmung des § 205 AußStrG betrifft trotz ihrer uneingeschränkten Formulierung nur die besonderen Regeln der §§ 143 bis 185 AußStrG zum Verlassenschaftsverfahren im III. Hauptstück des Gesetzes; demnach bleiben die Übergangsbestimmungen zum I. Hauptstück des Gesetzes unberührt und sind gemäß § 203 Abs 7 AußStrG die neuen Regeln über den Rekurs und den Revisionsrekurs anzuwenden, wenn das Datum der Entscheidung erster Instanz nach dem 31. 12. 2004 liegt; dies bezieht sich auch auf die Anfechtbarkeitsregeln (so schon: 6 Ob 76/06d, 6 Ob 55/06s und 8 Ob 6/06z).« Einordnung: Übergangsrecht, in `AussStrG.Geltung` (§ 205).
* § 143, OGH **RS0130664** (`ECLI:AT:OGH0002:2016:RS0130664`, 2Nc27/15s; 2016-03-17): Eine Todesfallmitteilung mit Wohnort in einem anderen Mitgliedstaat »kein Anlass für ein Tätigwerden der österreichischen Gerichte«; nach der Entscheidung setzt die amtswegige Einleitung (dort als § 142 Abs 1 bezeichnet) inländische Gerichtsbarkeit voraus. Einordnung: die Gerichtsbarkeit ist Eingabe von `einleitung`.
* § 144, OGH **RS0126973** (`ECLI:AT:OGH0002:2011:RS0126973`, 10Ob28/11g; 2011-05-31): »Wird ein Schriftsatz im Original mit der Unterschrift des den Einschreiter vertretenden Rechtsanwalts an das Verlassenschaftsgericht nachgereicht, erfolgt die notwendige Verbesserung, des zunächst nur an den Gerichtskommissär gerichteten, nicht unterfertigten Schriftsatzes. Somit gilt der Separationsantrag iSd § 144 Abs 2 AußStrG als rechtzeitig „vor der Einantwortung“ gestellt.« Einordnung: Verbesserung eines nur an den Gerichtskommissär gerichteten Schriftsatzes; die Wahrung der Frist durch beide Stellen ist modelliert, die Verbesserung nicht.
* § 146, OGH **RS0124148** (`ECLI:AT:OGH0002:2008:RS0124148`, 5Nc22/08t; 2008-11-04): »Zur Errichtung der Todfallsaufnahme ist das persönliche Erscheinen möglicher Erben oder naher Verwandter nicht notwendig. Auch andere Personen sind als Auskunftspersonen geeignet, wenn sie die Verhältnisse des Verstorbenen gut gekannt haben. Will also die Errichtung einer Todfallsaufnahme geladene Person den Weg zu dem nach § 105 JN zuständigen Bezirksgericht nicht zurücklegen, kann sie dem Gerichtskommissär auch andere geeignete Auskunftspersonen zur Errichtung der Todfallsaufnahme bekannt geben.« Einordnung: Ablauf der Aufnahme, nicht modelliert.

RS0107896 (Trefferliste zu § 144) betrifft den Unterhaltsvorschuss und ist nicht einschlägig. Die 142 Treffer zu § 145 betreffen überwiegend die frühere Verwaltung und Vertretung des Nachlasses nach § 145 AußStrG 1854 und § 810 ABGB; kein geprüfter Treffer legt die geltende Todesfallaufnahme aus. Sie sind in der Liste nach Überschriften gesichtet, nicht einzeln gelesen.

## Befunde

* § 146 Abs 2: Der Relativsatz ‚die sich auf die Tätigkeit des Verstorbenen im öffentlichen Dienst beziehen‘ wird auf alle vier Gegenstände bezogen (Lesart). Gegenlesart: nur auf Schriftstücke und Akten. Gegen sie spricht, dass ohne diesen Bezug keine Dienstbehörde bestimmt ist, der zu übergeben wäre.
* § 144 Abs 1 und Abs 2 Satz 2: Beide Sätze machen beide Stellen fristwahrend. Die richtige Stelle ändert daher nur, an wen man sich wenden soll, nicht die Rechtzeitigkeit.
* Bei schriftlicher Abhandlungspflege können die Parteien nach § 3 Abs 1 GKoärG unmittelbar dem Gericht vorlegen; dorthin eingebracht ist die Eingabe rechtzeitig, beim Gerichtskommissär sagt § 144 nichts.

## Annahmen

* Die inländische (internationale) Gerichtsbarkeit ist Eingabe; sie wird nicht geprüft.
* § 205 AußStrG (Anwendung auf Verfahren, die nach dem 31. Dezember 2004 anhängig wurden und nicht früher einleitbar waren, `AussStrG.Geltung.anwendbar205`) prüfen die Funktionen dieses Moduls nicht; die Datumsgrenzen setzen voraus, dass er erfüllt ist.
* Die Zuständigkeit nach der EuErbVO (Art 10 Abs 2, Art 11) ist Eingabe; sie wird nicht geprüft.
* Ob eine Erbenstellung bescheinigt ist, ist Eingabe.

## Nicht modelliert

* @nicht-modelliert 20003047/p145/abs1/satz1: Zuweisung an den Gerichtskommissär ohne Fallunterscheidung.
* Die Todesfallmitteilung des Standesamts und der Ablauf der Aufnahme (§ 145 im Übrigen).
* Die Prüfung der Zuständigkeit nach der EuErbVO.
* Todesfälle vor 2005: `einleitung` ohne Ergebnis (§ 205 Verfahren, die schon vorher anhängig waren oder hätten eingeleitet werden können, sind nicht modelliert).
* Todesfälle vor dem 17. August 2015 im Fall des § 143 Abs 2 (alte Regel zu § 106 JN): ohne Ergebnis.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 143 bis 146 AußStrG, OGH RS0126973 (Einleitung, Eingaben, Todesfallaufnahme) | `ausstr_einleitung_ausgaenge`, `ausstr_andere_stelle_wahrt_frist`

namespace AustrianLawLean.AussStrG.Todesfallverfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Einleitung (§ 143) -/

/-- Einleitung des Verlassenschaftsverfahrens. -/
inductive Einleitung where
  /-- Von Amts wegen (§ 143 Abs 1). -/
  | vonAmtsWegen
  /-- Auf Antrag einer Partei, die ihre Erbenstellung bescheinigt (§ 143 Abs 2). -/
  | aufAntrag
  /-- (Noch) nicht: Todesfall nicht bekannt oder im Fall des Abs 2 kein solcher Antrag. -/
  | nochNicht
  /-- Ohne inländische Gerichtsbarkeit ist kein Verfahren einzuleiten (§ 143 Abs 1, OGH RS0130664). -/
  | keineGerichtsbarkeit
  /-- Die inländische Gerichtsbarkeit ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Woraus sich die Ausnahme des § 143 Abs 2 ergeben kann. Die Zuständigkeit nach der EuErbVO ist eine Rechtsfrage mit eigener Fundstelle und hier Eingabe. -/
inductive Auslandslage where
  /-- Die Verlassenschaft befindet sich ausschließlich im Ausland. -/
  | ausschliesslichAusland
  /-- Für bewegliches Vermögen im Inland besteht die Abhandlungszuständigkeit nach Art. 10 Abs. 2 EuErbVO. -/
  | inlandBeweglichArt10Abs2
  /-- Für bewegliches Vermögen im Inland besteht die Abhandlungszuständigkeit nach Art. 11 EuErbVO. -/
  | inlandBeweglichArt11
  /-- Keiner dieser Fälle. -/
  | sonst
  deriving DecidableEq, Repr

/-- Fällt die Lage unter Abs 2? -/
def ausnahmeLage : Auslandslage → Bool
  | .sonst => false
  | _ => true

/-- **§ 143:** Einleitung am Todesfall `todestag`. `bekannt`: durch öffentliche Urkunde oder sonst auf unzweifelhafte Weise. `gerichtsbarkeit`: besteht inländische Gerichtsbarkeit? Ohne Ergebnis für Todesfälle vor 2005 und, im Fall des Abs 2, vor dem
    17. August 2015 (§ 207k Abs 3: der alte Abs 2 betraf im Ausland gelegenes bewegliches Vermögen, § 106 JN).
    * @key 20003047/p143/abs1
    * @key 20003047/p143/abs2/satz1 -/
def einleitung (todestag : Datum) (bekannt : Bool) (gerichtsbarkeit : Wertung) (lage : Auslandslage) (antragMitBescheinigterErbenstellung : Bool) : Option Einleitung :=
  if todestag.lt Geltung.inkrafttreten then none
  else if !bekannt then some .nochNicht
  else match gerichtsbarkeit with
    | .nein => some .keineGerichtsbarkeit
    | .offen => some .offen
    | .ja =>
      if !ausnahmeLage lage then some .vonAmtsWegen
      else Geltung.nurGeltend 143 2 todestag (if antragMitBescheinigterErbenstellung then .aufAntrag else .nochNicht)

/-- **§ 143 Abs 2 Satz 2:** Ist die auf Antrag eingeleitete Abhandlung mit Beschluss einzustellen? Nur wenn sich ergibt, dass dem Antragsteller keine Erbberechtigung
    zukommt, **und** das Verfahren nicht auf Grund anderer Anträge fortzusetzen ist. Fehlt eine Voraussetzung, ordnet der Satz nichts an.
    * @key 20003047/p143/abs2/satz2 -/
def einstellung143 (todestag : Datum) (erbberechtigungFehlt andereAntraege : Bool) : Option Ausgang :=
  Geltung.nurGeltend 143 2 todestag (if erbberechtigungFehlt && !andereAntraege then .besteht else .nichtGeregelt)

/-! ## Eingaben (§ 144) -/

/-- Wofür das Anbringen ist. -/
inductive Anbringen where
  /-- Eine Eingabe im Verlassenschaftsverfahren (Abs 1). -/
  | eingabe
  /-- Rechtsmittel, Rechtsmittelbeantwortung oder sonstiges Anbringen, das auf eine Entscheidung durch das Gericht zielt (Abs 2). -/
  | aufGerichtsentscheidung
  deriving DecidableEq, Repr

/-- Wohin das Anbringen gerichtet wird. -/
inductive Stelle where
  | gerichtskommissaer
  | gericht
  /-- Eine andere Stelle. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 144 Abs 1 und Abs 2 Satz 1:** An welche Stelle ist das Anbringen zu richten? Bei schriftlicher Abhandlungspflege nimmt Abs 1 die Eingabe aus; nach § 3 Abs 1 GKoärG können die Parteien sie dann unmittelbar dem Gericht vorlegen; `.gericht` ist die Antwort für diesen gewählten schriftlichen Weg.
    * @key 20003047/p144/abs1
    * @key 20003047/p144/abs2/satz1 -/
def richtigeStelle (schriftlicheAbhandlungspflege : Bool) : Anbringen → Stelle
  | .eingabe => if schriftlicheAbhandlungspflege then .gericht else .gerichtskommissaer
  | .aufGerichtsentscheidung => .gericht

/-- **§ 144 Abs 1 Halbsatz 2 und Abs 2 Satz 2:** Ist das Anbringen rechtzeitig, das am Tag `eingebracht` an `an` gerichtet wurde? Gerichtskommissär und Gericht wahren die Frist, auch wenn die jeweils
    andere Stelle richtig gewesen wäre; nach dem Fristende (`fristEnde`, § 23 AußStrG mit §§ 125, 126 ZPO) ist es an keiner Stelle rechtzeitig. Für eine dritte Stelle und, bei schriftlicher
    Abhandlungspflege, für eine an den Gerichtskommissär gerichtete Eingabe sagt § 144 innerhalb der Frist nichts (`offen`).
    * @key 20003047/p144/abs1
    * @key 20003047/p144/abs2/satz2 -/
def rechtzeitig144 (schriftlicheAbhandlungspflege : Bool) (a : Anbringen) (an : Stelle) (fristEnde : Ende) (eingebracht : Nat) : Wertung :=
  match fristEnde.rechtzeitig eingebracht with
  | .nein => .nein
  | r =>
    if an = .andere || (schriftlicheAbhandlungspflege && a = .eingabe && an = .gerichtskommissaer) then .offen else r

/-- **§ 144 Abs 3:** Muss der Gerichtskommissär den Akt unverzüglich vorlegen? Wenn das Gericht es verlangt oder eine Entscheidung des Gerichtes erforderlich ist (Wertung).
    Sonst sagt Abs 3 nichts.
    * @key 20003047/p144/abs3 -/
def aktVorlegen (gerichtVerlangt : Bool) (entscheidungErforderlich : Wertung) : Ausgang :=
  if gerichtVerlangt then .besteht
  else match entscheidungErforderlich with
    | .ja => .besteht
    | .nein => .nichtGeregelt
    | .offen => .offen

/-! ## Todesfallaufnahme und Erhebungen (§§ 145, 145a, 146) -/

/-- Angaben der Todesfallaufnahme nach § 145 Abs 2. -/
inductive Angabe where
  /-- Z 1: Person, letzter Wohnsitz, für die Zuständigkeit erhebliche Umstände. -/
  | personUndZustaendigkeit
  /-- Z 2: hinterlassenes Vermögen samt Rechten und Verbindlichkeiten. -/
  | vermoegenUndVerbindlichkeiten
  /-- Z 3: Begräbniskosten und wer sie vorgestreckt hat. -/
  | begraebniskosten
  /-- Z 4: Urkunden über letztwillige Anordnungen, Widerruf, Verträge, Zeugen. -/
  | urkundenUndZeugen
  /-- Z 5: gesetzliche und letztwillig berufene Erben. -/
  | erben
  /-- Z 6: Personen, deren gesetzlicher Vertreter der Verstorbene war. -/
  | vertretene
  deriving DecidableEq, Repr

/-- Alle sechs Angaben. -/
def alleAngaben : List Angabe :=
  [.personUndZustaendigkeit, .vermoegenUndVerbindlichkeiten, .begraebniskosten, .urkundenUndZeugen, .erben, .vertretene]

/-- **§ 145 Abs 2:** Welche Angaben fehlen?
    * @key 20003047/p145/abs2/satz1
    * @key 20003047/p145/abs2/z1
    * @key 20003047/p145/abs2/z2
    * @key 20003047/p145/abs2/z3
    * @key 20003047/p145/abs2/z4
    * @key 20003047/p145/abs2/z5
    * @key 20003047/p145/abs2/z6 -/
def fehlendeAngaben (angaben : List Angabe) : List Angabe := alleAngaben.filter fun a => !angaben.contains a

/-- **§ 145 Abs 1 Satz 2:** Ist ein Umstand zu erheben? Zu erheben hat der Gerichtskommissär (§ 2 GKoärG, Satz 1) alles, was für die Abhandlung oder für pflegschaftsgerichtliche Maßnahmen erforderlich ist (Wertungen je Zweck).
    * @key 20003047/p145/abs1/satz2 -/
def zuErheben (fuerAbhandlung fuerPflegschaft : Wertung) : Ausgang := Ausgang.ausWertung (Wertung.oder fuerAbhandlung fuerPflegschaft)

/-- Die Art der Ermittlung von Umfang und Wert des Vermögens (§ 145a Abs 1 Z 1 und 2, beispielhaft). -/
inductive Ermittlungsweg where
  /-- Z 1: Befragung von Auskunftspersonen. -/
  | auskunftspersonen
  /-- Z 2: Abfragen im Grundbuch, Firmenbuch und, soweit erforderlich, anderen Registern. -/
  | register
  /-- Ein Sachverständiger. -/
  | sachverstaendiger
  deriving DecidableEq, Repr

/-- **§ 145a Abs 1:** Ist dieser Weg zulässig? Umfang und Wert sind auf einfache Weise und ohne weitwendige Erhebungen zu ermitteln, „insbesondere“ nach Z 1 und 2
    (Beispiele); einen Sachverständigen soll man tunlichst nicht beiziehen (`tunlichOhne` ist die Wertung, ob er entbehrlich ist).
    * @key 20003047/p145a/abs1/satz1
    * @key 20003047/p145a/abs1/satz2
    * @key 20003047/p145a/abs1/z1
    * @key 20003047/p145a/abs1/z2 -/
def ermittlungsweg (tunlichOhne : Wertung) : Ermittlungsweg → Ausgang
  | .auskunftspersonen => .besteht
  | .register => .besteht
  | .sachverstaendiger => match tunlichOhne with
    | .ja => .nichtGeregelt
    | .nein => .besteht
    | .offen => .offen

/-- **§ 145a Abs 2:** Ist die Abfrage der Testamentsregister erledigt? Beide Register (Zentrales Testamentsregister und Testamentsregister der Rechtsanwälte) sind abzufragen
    und das Ergebnis ist zu dokumentieren. Nur für Verfahren, die nach dem 31. Dezember 2016 anhängig wurden (§ 207k Abs 2).
    * @key 20003047/p145a/abs2 -/
def registerabfrageErledigt (anhaengig : Datum) (zentralesTestamentsregister rechtsanwaltsregister dokumentiert : Bool) : Option Bool :=
  Geltung.nurAb Geltung.fassungAb145a anhaengig (zentralesTestamentsregister && rechtsanwaltsregister && dokumentiert)

/-- **§ 145a Abs 3:** Ist die Beendigung zu registrieren? Wenn im Zentralen Vertretungsverzeichnis für den Verstorbenen eine Vorsorgevollmacht oder
    Erwachsenenvertretung eingetragen ist, ob als vertretene Person oder als Vertreter. `tag`: Tag der Handlung des Gerichtskommissärs im anhängigen Verfahren, nicht der Tag, an dem das Verfahren begann.
    Nach § 207m Abs 1 gilt die Bestimmung „auf Verfahren anzuwenden, die nach dem 30. Juni 2018 anhängig sind oder anhängig werden“; ohne Ergebnis für Handlungen vor dem 1. Juli 2018.
    * @key 20003047/p145a/abs3 -/
def beendigungRegistrieren (tag : Datum) (eingetragenAlsVertretener eingetragenAlsVertreter : Bool) : Option Ausgang :=
  Geltung.nurAb Geltung.fassungAb145a3 tag (if eingetragenAlsVertretener || eingetragenAlsVertreter then .besteht else .nichtGeregelt)

/-- Eine Vertrauensperson beim Öffnen. -/
structure Vertrauensperson where
  /-- Volljährig. -/
  volljaehrig : Bool
  /-- Angehörige, Mitbewohner oder Nachbarn (nur „vorzugsweise“). -/
  angehoerigeMitbewohnerNachbar : Bool
  deriving DecidableEq, Repr

/-- **§ 146 Abs 1:** Darf der Gerichtskommissär Wohnung, Geschäftslokal, Schrankfächer oder Behältnisse öffnen? „kann zum Zweck der Erhebungen“, und unter Beiziehung von mindestens zwei volljährigen Vertrauenspersonen.
    Ohne den Zweck gibt Abs 1 keine Befugnis, schließt andere Grundlagen (etwa die Sicherung nach § 147) aber nicht aus (`nichtGeregelt`). Ohne die beiden Personen ist die Öffnung ausgeschlossen (**Lesart**: „Dazu sind … beizuziehen“ ist
    Voraussetzung; Gegenlesart: bloße Ordnungsvorschrift).
    * @key 20003047/p146/abs1/satz1
    * @key 20003047/p146/abs1/satz2 -/
def oeffnenBefugt (zurErhebung : Bool) (beigezogen : List Vertrauensperson) : Ausgang :=
  if !zurErhebung then .nichtGeregelt
  else if decide (2 ≤ (beigezogen.filter (·.volljaehrig)).length) then .besteht else .ausgeschlossen

/-- **§ 146 Abs 1 Satz 2 Halbsatz 2:** Ist eine beigezogene Person zur Hilfeleistung verpflichtet? „diese sind zur Hilfeleistung verpflichtet“: die als Vertrauenspersonen beigezogenen volljährigen Personen.
    * @key 20003047/p146/abs1/satz2 -/
def hilfeleistungPflicht (alsVertrauenspersonBeigezogen : Bool) (p : Vertrauensperson) : Ausgang :=
  if alsVertrauenspersonBeigezogen && p.volljaehrig then .besteht else .nichtGeregelt

/-- **§ 146 Abs 2:** Sind Fremdgelder, Kassenschlüssel, Schriftstücke oder Akten ohne nähere Einsicht sicherzustellen und der Dienstbehörde zu übergeben? Wenn sie sich auf die Tätigkeit im öffentlichen Dienst beziehen.
    **Lesart:** Der Relativsatz erfasst alle vier Gegenstände (Gegenlesart: nur Schriftstücke und Akten); ohne Bezug ordnet Abs 2 nichts an.
    * @key 20003047/p146/abs2 -/
def sicherzustellen (bezugOeffentlicherDienst : Bool) : Ausgang :=
  if bezugOeffentlicherDienst then .besteht else .nichtGeregelt

/-- **§ 146 Abs 3:** Ist der Tod der auszahlenden Stelle zu melden? Bei fortlaufenden Zahlungen aus öffentlichen Kassen, wenn die Stelle nicht schon offenkundig Kenntnis hat.
    * @key 20003047/p146/abs3 -/
def todMelden (fortlaufendeZahlungenOeffentlich offenkundigBekannt : Bool) : Ausgang :=
  if fortlaufendeZahlungenOeffentlich && !offenkundigBekannt then .besteht else .nichtGeregelt

/-- **§ 146 Abs 4:** Trifft den Gerichtskommissär die Pflicht, alles zu unterlassen, was Geheimhaltungsinteressen beeinträchtigen könnte? Seit dem 1. September 2025
    (§ 207s, BGBl. I Nr. 50/2025) bei jeder gesetzlichen Geheimhaltungspflicht des Verstorbenen; davor bei „Amts- oder Berufsgeheimnis“. Das Fassungsdatum
    ist der Tag der Handlung. Ohne Ergebnis vor 2005.
    * @key 20003047/p146/abs4 -/
def geheimnisWahren (tag : Datum) (gesetzlicheGeheimhaltungspflicht amtsOderBerufsgeheimnis : Bool) : Option Ausgang :=
  if Geltung.stand 146 4 tag = .geltendeFassung then
    some (if gesetzlicheGeheimhaltungspflicht then .besteht else .nichtGeregelt)
  else if Geltung.stand 146 4 tag = .fruehereFassung then
    some (if amtsOderBerufsgeheimnis then .besteht else .nichtGeregelt)
  else none

/-! ## Sätze -/

/-- **§ 143:** alle Ausgänge; ohne inländische Gerichtsbarkeit wird nicht eingeleitet, die Ausnahme braucht Antrag und bescheinigte Erbenstellung, für Todesfälle vor dem 17. August 2015 gibt es dazu und für Todesfälle vor 2005 überhaupt keine Antwort. -/
theorem ausstr_einleitung_ausgaenge :
    einleitung ⟨2026, 1, 1⟩ true .ja .sonst false = some .vonAmtsWegen ∧
    einleitung ⟨2026, 1, 1⟩ false .ja .sonst true = some .nochNicht ∧
    einleitung ⟨2026, 1, 1⟩ false .nein .sonst true = some .nochNicht ∧
    einleitung ⟨2026, 1, 1⟩ true .nein .sonst true = some .keineGerichtsbarkeit ∧
    einleitung ⟨2026, 1, 1⟩ true .offen .sonst true = some .offen ∧
    einleitung ⟨2026, 1, 1⟩ true .ja .ausschliesslichAusland false = some .nochNicht ∧
    einleitung ⟨2026, 1, 1⟩ true .ja .ausschliesslichAusland true = some .aufAntrag ∧
    einleitung ⟨2026, 1, 1⟩ true .ja .inlandBeweglichArt10Abs2 false = some .nochNicht ∧
    einleitung ⟨2026, 1, 1⟩ true .ja .inlandBeweglichArt11 true = some .aufAntrag ∧
    einleitung ⟨2015, 8, 17⟩ true .ja .ausschliesslichAusland true = some .aufAntrag ∧
    einleitung ⟨2015, 8, 16⟩ true .ja .ausschliesslichAusland true = none ∧
    einleitung ⟨2015, 8, 16⟩ true .ja .sonst false = some .vonAmtsWegen ∧
    einleitung ⟨2005, 1, 1⟩ true .ja .sonst false = some .vonAmtsWegen ∧
    einleitung ⟨2004, 12, 31⟩ true .ja .sonst false = none ∧
    einleitung ⟨2004, 12, 31⟩ false .ja .sonst false = none := by decide

/-- **§ 143 Abs 2 Satz 2:** eingestellt nur, wenn beide Voraussetzungen vorliegen. -/
theorem ausstr_einstellung_beide :
    einstellung143 ⟨2026, 1, 1⟩ true false = some .besteht ∧ einstellung143 ⟨2026, 1, 1⟩ true true = some .nichtGeregelt ∧
    einstellung143 ⟨2026, 1, 1⟩ false false = some .nichtGeregelt ∧ einstellung143 ⟨2015, 8, 16⟩ true false = none := by decide

/-- **§ 144:** richtige Stelle je Art; bei schriftlicher Abhandlungspflege das Gericht (§ 3 Abs 1 GKoärG). -/
theorem ausstr_richtige_stelle :
    richtigeStelle false .eingabe = .gerichtskommissaer ∧ richtigeStelle true .eingabe = .gericht ∧
    richtigeStelle false .aufGerichtsentscheidung = .gericht ∧ richtigeStelle true .aufGerichtsentscheidung = .gericht := by decide

/-- **§ 144 Abs 1 und 2:** Die jeweils andere Stelle wahrt die Frist, aber nur innerhalb der Frist; verspätet ist überall verspätet; bei schriftlicher Abhandlungspflege bleibt die Eingabe an den Gerichtskommissär offen. -/
theorem ausstr_andere_stelle_wahrt_frist :
    rechtzeitig144 false .eingabe .gericht (.am 100) 100 = .ja ∧ rechtzeitig144 false .eingabe .gericht (.am 100) 101 = .nein ∧
    rechtzeitig144 false .aufGerichtsentscheidung .gerichtskommissaer (.am 100) 100 = .ja ∧
    rechtzeitig144 false .aufGerichtsentscheidung .gerichtskommissaer (.am 100) 101 = .nein ∧
    rechtzeitig144 true .eingabe .gericht (.am 100) 99 = .ja ∧ rechtzeitig144 true .eingabe .gericht (.am 100) 101 = .nein ∧
    rechtzeitig144 true .eingabe .gerichtskommissaer (.am 100) 99 = .offen ∧ rechtzeitig144 true .eingabe .gerichtskommissaer (.am 100) 101 = .nein ∧
    rechtzeitig144 true .aufGerichtsentscheidung .gerichtskommissaer (.am 100) 100 = .ja ∧
    rechtzeitig144 false .eingabe .gerichtskommissaer (.offen 99 101) 100 = .offen ∧ rechtzeitig144 false .eingabe .andere (.am 100) 99 = .offen ∧
    rechtzeitig144 false .eingabe .andere (.am 100) 101 = .nein := by decide

/-- **§ 144 Abs 3:** Verlangen genügt; sonst zählt die Erforderlichkeit. -/
theorem ausstr_akt_vorlegen :
    aktVorlegen true .nein = .besteht ∧ aktVorlegen false .ja = .besteht ∧ aktVorlegen false .nein = .nichtGeregelt ∧ aktVorlegen false .offen = .offen := by decide

/-- **§ 145 Abs 2:** Vollständig erst mit allen sechs Angaben. -/
theorem ausstr_sechs_angaben :
    alleAngaben.length = 6 ∧ fehlendeAngaben alleAngaben = [] ∧ fehlendeAngaben (alleAngaben.erase .begraebniskosten) = [.begraebniskosten] := by decide

/-- **§ 145a Abs 1:** Auskunftspersonen und Register genügen immer; der Sachverständige hängt von der Wertung ab. -/
theorem ausstr_ermittlung :
    ermittlungsweg .ja .auskunftspersonen = .besteht ∧ ermittlungsweg .ja .register = .besteht ∧
    ermittlungsweg .ja .sachverstaendiger = .nichtGeregelt ∧ ermittlungsweg .nein .sachverstaendiger = .besteht ∧
    ermittlungsweg .offen .sachverstaendiger = .offen ∧ zuErheben .nein .nein = .nichtGeregelt ∧ zuErheben .ja .nein = .besteht ∧
    zuErheben .nein .ja = .besteht := by decide

/-- **§ 145a Abs 2 und 3:** Ohne beide Register und Dokumentation nicht erledigt; Stichtage 2017 und 2018 beidseitig. -/
theorem ausstr_register :
    registerabfrageErledigt ⟨2017, 1, 1⟩ true true true = some true ∧ registerabfrageErledigt ⟨2017, 1, 1⟩ false true true = some false ∧
    registerabfrageErledigt ⟨2017, 1, 1⟩ true false true = some false ∧ registerabfrageErledigt ⟨2017, 1, 1⟩ true true false = some false ∧
    registerabfrageErledigt ⟨2016, 12, 31⟩ true true true = none ∧
    beendigungRegistrieren ⟨2018, 7, 1⟩ true false = some .besteht ∧ beendigungRegistrieren ⟨2018, 7, 1⟩ false true = some .besteht ∧
    beendigungRegistrieren ⟨2018, 7, 1⟩ false false = some .nichtGeregelt ∧ beendigungRegistrieren ⟨2018, 6, 30⟩ true true = none := by decide

/-- **§ 146 Abs 1:** Zwei volljährige Vertrauenspersonen; ein Minderjähriger zählt nicht; die Beigezogenen müssen helfen. -/
theorem ausstr_zwei_vertrauenspersonen :
    oeffnenBefugt true [⟨true, true⟩, ⟨true, false⟩] = .besteht ∧ oeffnenBefugt true [⟨true, true⟩] = .ausgeschlossen ∧
    oeffnenBefugt true [⟨true, true⟩, ⟨false, true⟩] = .ausgeschlossen ∧ oeffnenBefugt false [⟨true, true⟩, ⟨true, true⟩] = .nichtGeregelt ∧
    hilfeleistungPflicht true ⟨true, false⟩ = .besteht ∧ hilfeleistungPflicht false ⟨true, false⟩ = .nichtGeregelt ∧ hilfeleistungPflicht true ⟨false, true⟩ = .nichtGeregelt := by decide

/-- **§ 146 Abs 1 „vorzugsweise“:** Ob die Vertrauensperson angehörig, Mitbewohnerin oder Nachbarin ist, ändert die Befugnis nicht. -/
theorem ausstr_vorzugsweise_unerheblich (z a b c d : Bool) :
    oeffnenBefugt z [⟨a, c⟩, ⟨b, d⟩] = oeffnenBefugt z [⟨a, false⟩, ⟨b, false⟩] := by
  cases z <;> cases a <;> cases b <;> cases c <;> cases d <;> decide

/-- **§ 146 Abs 2 bis 4:** Fund, Meldung, Geheimnis. -/
theorem ausstr_fund_meldung_geheimnis :
    sicherzustellen true = .besteht ∧ sicherzustellen false = .nichtGeregelt ∧
    todMelden true false = .besteht ∧ todMelden true true = .nichtGeregelt ∧ todMelden false false = .nichtGeregelt ∧
    geheimnisWahren ⟨2025, 9, 1⟩ true false = some .besteht ∧ geheimnisWahren ⟨2025, 9, 1⟩ false true = some .nichtGeregelt ∧
    geheimnisWahren ⟨2025, 8, 31⟩ true false = some .nichtGeregelt ∧ geheimnisWahren ⟨2025, 8, 31⟩ false true = some .besteht ∧
    geheimnisWahren ⟨2004, 12, 31⟩ true true = none := by decide

/-- Jede Angabe steht einmal in der Liste. -/
theorem ausstr_angaben_verschieden : alleAngaben.Nodup := by decide

end AustrianLawLean.AussStrG.Todesfallverfahren
