import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.StVG.Geltung
import AustrianLawLean.StVG.PflichtenGefangener
import AustrianLawLean.StVG.Vollzugsbehoerden
import AustrianLawLean.StVG.Ordnungsstrafverfahren

/-!
# Ansuchen und Beschwerden (§§ 119, 120, 121 und 121a StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 119 (`NOR12028281`, seit 1. Jänner 1970), § 120 (`NOR40156031`, seit 1. Jänner 2014), § 121 (`NOR40281230`, seit 1. November 2026), § 121a (`NOR40281231`, seit 1. November 2026).
Frühere gelesene Stände: § 121 `NOR40203107` (25. Mai 2018 bis 31. Oktober 2026, gleicher Wortlaut bis auf den Ministeriumsnamen), § 121a `NOR40156038` (1. Jänner 2014 bis 31. Oktober 2026, ohne die Einbringung nach Strafvollzugsortsänderung).

Zitate:
* **§ 119 StVG:**
  * § 119 Satz 1: „Die Strafgefangenen haben das Recht, hinsichtlich des ihre Person betreffenden Vollzuges in angemessener Form mündlich oder schriftlich Ansuchen zu stellen.“
  * § 119 Satz 2: „Zu diesem Zweck haben sie sich in Fällen, die keinen Aufschub dulden, an den zunächst erreichbaren Strafvollzugsbediensteten, sonst zu der in der Hausordnung festzusetzenden Tageszeit an den hiefür zuständigen Strafvollzugsbediensteten zu wenden.“
* **§ 120 StVG:**
  * § 120 Abs 1 Satz 1: „Die Strafgefangenen können sich gegen jede ihre Rechte betreffende Entscheidung oder Anordnung und über jedes ihre Rechte betreffende Verhalten der Strafvollzugsbediensteten beschweren.“
  * § 120 Abs 1 Satz 2: „Über die Art der ärztlichen Behandlung können sich die Strafgefangenen jedoch nur nach § 122 beschweren.“
  * § 120 Abs 1 Satz 3: „Die Beschwerde hat die angefochtene Entscheidung, Anordnung oder das Verhalten zu bezeichnen und die Gründe für die Erhebung der Beschwerde, soweit sie nicht offenkundig sind, darzulegen.“
  * § 120 Abs 2 Satz 1: „Beschwerde gegen eine Entscheidung kann spätestens am vierzehnten Tag nach jenem Tag erhoben werden, an welchem die Entscheidung dem Strafgefangenen verkündet oder zugestellt worden ist.“
  * § 120 Abs 2 Satz 2: „Hat der Beschwerdeführer spätestens am dritten Tag nach dem Tag der Verkündung eine schriftliche Ausfertigung der Entscheidung verlangt, so ist für den Lauf der Frist die Zustellung der schriftlichen Ausfertigung maßgeblich.“
  * § 120 Abs 2 Satz 3: „In allen übrigen Fällen kann eine Beschwerde außer bei Gefahr im Verzug frühestens am ersten Tag, spätestens aber am vierzehnten Tag nach jenem Tag erhoben werden, an welchem dem Strafgefangenen der Beschwerdegrund bekanntgeworden ist.“
  * § 120 Abs 2 Satz 4: „Eine Beschwerde ist nicht mehr zulässig, wenn der Strafgefangene nach der Zustellung oder Verkündung der Entscheidung ausdrücklich auf die Beschwerde verzichtet hat.“
  * § 120 Abs 2 Satz 5: „Beschwerden sind schriftlich oder zu der vom Anstaltsleiter festzusetzenden Tageszeit mündlich bei dem hiefür zuständigen Strafvollzugsbediensteten einzubringen.“
  * § 120 Abs 3 Satz 1: „Die Erhebung einer Beschwerde hat keine aufschiebende Wirkung.“
  * § 120 Abs 3 Satz 2: „Der Anstaltsleiter und das mit der Beschwerde angerufene Gericht können jedoch vom Amts wegen oder auf Antrag des Beschwerdeführers die aufschiebende Wirkung zuerkennen, wenn dem nicht zwingende öffentliche Interessen entgegenstehen und wenn nach Abwägung aller berührten Interessen mit dem Vollzug der angefochtenen Anordnung oder Entscheidung für den Beschwerdeführer ein unverhältnismäßiger Nachteil verbunden wäre.“
* **§ 121 StVG:**
  * § 121 Abs 1 Satz 1: „Über Beschwerden gegen Strafvollzugsbedienstete oder deren Anordnungen hat der Anstaltsleiter zu entscheiden.“
  * § 121 Abs 1 Satz 2: „Richtet sich eine Beschwerde gegen eine Entscheidung, Anordnung oder ein Verhalten des Anstaltsleiters oder gegen die Verletzung der Entscheidungspflicht durch den Anstaltsleiter, und hilft er der Beschwerde nicht selbst ab, so hat darüber das Vollzugsgericht (§ 16 Abs. 3) zu entscheiden.“
  * § 121 Abs 2 Satz 1: „Soweit der Sachverhalt nicht genügend bekannt ist, sind vor der Erledigung Erhebungen anzustellen.“
  * § 121 Abs 2 Satz 2: „Bei der Vorlage von Beschwerden hat der Anstaltsleiter einen kurzen Bericht anzuschließen, soweit sich der Sachverhalt nicht schon aus den etwa mitvorgelegten Akten ergibt.“
  * § 121 Abs 2 Satz 3: „Das Gericht kann auch das in Strafsachen tätige Landesgericht, in dessen Sprengel die betroffene Anstalt gelegen ist, um Erhebungen im Rechtshilfeweg ersuchen.“
  * § 121 Abs 3: „Vor der Entscheidung ist der Beschwerdeführer zu hören, es sei denn, dass eine solche Anhörung nach den Umständen des Falls nicht erforderlich erscheint, insbesondere weil der Sachverhalt bereits hinreichend geklärt scheint oder der Beschwerde insoweit zur Gänze stattgegeben wird.“
  * § 121 Abs 4 Satz 1: „Ein Beschwerdeerkenntnis hat der Anstaltsleiter oder ein von ihm beauftragter Strafvollzugsbediensteter dem Strafgefangenen zu verkünden.“
  * § 121 Abs 4 Satz 2: „Richtet sich die Beschwerde gegen die Person des Anstaltsleiters, hat dessen Stellvertreter oder ein von diesem beauftragter Strafvollzugsbediensteter das Beschwerdeerkenntnis zu verkünden.“
  * § 121 Abs 4 Satz 3: „Zugleich ist der Strafgefangene über die Möglichkeit einer weiteren Beschwerde zu belehren.“
  * § 121 Abs 4 Satz 4: „Auf sein Verlangen ist dem Strafgefangenen auch eine schriftliche Ausfertigung der Entscheidung zuzustellen.“
  * § 121 Abs 5: „Gegen die Entscheidung des Vollzugsgerichts können der Strafgefangene und der Bundesminister für Justiz binnen sechs Wochen Beschwerde an das Oberlandesgericht Wien wegen Rechtswidrigkeit erheben.“
* **§ 121a StVG:**
  * § 121a Abs 1 Satz 1: „Die §§ 120, 121 sind auf das gerichtliche Beschwerdeverfahren nach den §§ 16 Abs. 3 und 16a Abs. 1 sinngemäß mit folgender Maßgabe anzuwenden:“
  * § 121a Abs 1 Z 1: „Zur Erhebung der Beschwerde ist berechtigt, wer behauptet, in einem subjektiven Recht nach diesem Bundesgesetz verletzt zu sein.“
  * § 121a Abs 1 Z 2 Satz 1: „Beschwerden sind bei der Behörde einzubringen, gegen die sich die Beschwerde richtet.“
  * § 121a Abs 1 Z 2 Satz 2: „Kommt es während eines anhängigen Verfahrens zu einer Strafvollzugsortsänderung (§ 10), kann die Beschwerde schriftlich oder mündlich bei der Justizanstalt eingebracht werden, in der die Strafe nunmehr vollzogen wird.“
  * § 121a Abs 1 Z 2 Satz 3: „Wird eine Beschwerde innerhalb der Beschwerdefrist beim zuständigen Gericht eingebracht, so gilt dies als rechtzeitige Einbringung.“
  * § 121a Abs 1 Z 2 Satz 4: „In diesem Fall hat das Gericht die bei ihr eingebrachte Beschwerde unverzüglich an die Behörde weiterzuleiten, gegen die sich die Beschwerde richtet.“
  * § 121a Abs 2: „Soweit eine an ein Gericht gerichtete Beschwerde die Wahrnehmung des Aufsichtsrechts über die von der Beschwerde betroffene Vollzugseinrichtung erfordert, hat das Gericht die Beschwerde an die nach den §§ 11 bis 14 zuständige Vollzugsbehörde weiterzuleiten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026: RIS Justiz unter den Normen § 119, § 121 und § 121a StVG (0 Treffer) und § 120 StVG (2 Rechtssätze). VwGH zu § 120: über 100 Treffer, davon die ersten 100 nur nach Titeln gesehen; die Abfrage nach ‚Frist‘ (6 Treffer) gelesen. VfGH zu § 120: 28 Treffer (20 gesehen), zu § 121: 12 (Zusammenfassungen gesehen). Zum Ende der Beschwerdefrist an einem Samstag, Sonntag oder Feiertag wurde gezielt gesucht (RIS Justiz im Volltext: ‚Strafvollzug UND Ordnungswidrigkeit UND Beschwerdefrist‘, 1 Treffer, OLG Wien 32Bs36/25s; ‚120 StVG UND Fristende‘, 0 Treffer): **keine Entscheidung zum Fristende am freien Tag gefunden**.

* § 120 Abs 2, VwGH **2005/06/0033** (25. April 2006; nur der Rechtssatz gelesen): § 62 Abs 3 AVG (Verlangen einer schriftlichen Ausfertigung binnen drei Tagen) ist anzuwenden; die Frist läuft ab der Zustellung der Ausfertigung.
* § 120 und das AVG, VwGH **98/20/0588** (nur der Rechtssatz gelesen): Das AVG ist in Verfahren nach dem StVG ‚grundsätzlich anzuwenden‘.
* § 120 Abs 2 Satz 5, VwGH **2009/06/0116** (nur der Rechtssatz gelesen): Die Einbringung beim zuständigen Bediensteten genügt; zu einer früheren Nummerierung.
* § 120 Abs 2 Satz 3, VwGH **2010/06/0009** (nur der Rechtssatz gelesen): Die Frist läuft ab Kenntnis der Verweigerung, nicht ab späteren Gründen.
* § 120 und § 122, VwGH **2009/06/0205** (nur der Rechtssatz gelesen): Die allgemeine Beschwerde richtet sich nach § 122.
* § 120, VwGH **97/20/0241** (nur der Rechtssatz gelesen): Vor Ablauf der Frist des § 73 AVG ist eine Verzögerung nicht zu rügen; Aufsichtsbeschwerde.
* § 120, VwGH **1580/70** (nur der Rechtssatz gelesen): Eine vor einer Sperrfrist eingebrachte Beschwerde wird nicht rechtzeitig.
* § 120, OLG Wien **RW0000934** (132Bs394/18p; Volltext geholt, nicht ausgewertet): »Kein postmortales Vertretungsrecht des gerichtlichen Erwachsenenvertreters.« Nicht gerechnet.
* § 120, OGH **RS0059479** (9Os187/71, 1972; nur der Rechtssatz gelesen): zur Untersuchungshaft, nicht einschlägig.
* § 121a, VfGH **G133/2024** (25. Juni 2025; Zusammenfassung gelesen): Aufhebung eines Ausschlusses der Verfahrenshilfe in § 17 Abs 2 Z 1 mit Ende 30. Juni 2026; das Verfahrensrecht rechnet das Modul `StVG.Vollzugsgericht`.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **Beginn der Frist gegen das Vollzugsgericht.** § 121 Abs 5 nennt ‚binnen sechs Wochen‘ ohne Beginn; das Modell rechnet ab dem Tag der Zustellung (Lesart).
* **Fristende an einem freien Tag.** § 120 Abs 2 sagt nicht, was gilt, wenn der vierzehnte Tag auf einen Samstag, Sonntag oder Feiertag fällt. Das StVG verweist für das Ordnungsstrafverfahren und das gerichtliche Verfahren auf AVG und VStG (§ 107 Abs 4, § 17 Abs 2, § 22 Abs 3); danach verschiebt § 33 Abs 2 AVG das Ende. Die Gegenlesart: Das StVG regelt die Frist selbst, und eine Verschiebung steht nicht darin. Das Modell rechnet beide Lesarten und gibt bei Abweichung ‚offen‘ aus.

## Befunde

* **Vierzehn Tage, aber wann endet die Frist? (`stvgBeschwerdefristWochenende`):** Fällt der vierzehnte Tag auf einen freien Tag, hängt die Rechtzeitigkeit einer Einbringung am folgenden Werktag an der Lesart und bleibt ‚offen‘.
* **Ausfertigung verlangen, bevor der dritte Tag um ist (`stvgBeschwerdefristAusfertigung`):** Dann läuft die Frist erst mit der Zustellung der schriftlichen Ausfertigung.
* **Ärztliche Behandlung nur auf anderem Weg (`stvgBeschwerdeberechtigung`):** Die Art der ärztlichen Behandlung kann nur nach § 122 gerügt werden.
* **Falsches Gericht (`stvgEinbringung`):** Eine innerhalb der Frist beim zuständigen Gericht eingebrachte Beschwerde gilt als rechtzeitig.

**Annahmen:** Eine Beschwerde, die nach der Verkündung, aber vor Zustellung der verlangten Ausfertigung eingebracht wird, gilt als rechtzeitig (die Frist hat noch nicht begonnen; Lesart). Tage werden als Zählwerte seit dem 1. Jänner 2000 gerechnet; der Kalender ist der der Feiertage nach ARG, die Notifikation des Karfreitags wird als Wertung mitgeführt. Gefahr im Verzug und die Unverhältnismäßigkeit eines Nachteils sind Wertungen.

## Nicht modelliert

* @nicht-modelliert p120/abs3/satz1: Die Erhebung der Beschwerde hat keine aufschiebende Wirkung, ohne Ausnahme und ohne Merkmal; die Zuerkennung rechnet `aufschiebendeWirkungZuerkennbar`.
* @nicht-modelliert p120/abs3/satz3: Anmerkung des RIS zur Aufhebung eines Absatzes, keine Rechtsfolge.
* @nicht-modelliert p121/abs2/satz3: Ersuchen des Gerichts um Erhebungen im Rechtshilfeweg; Ermessen ohne Merkmal.
* Die ärztliche Beschwerde und der Instanzenzug darüber hinaus. Das Aufsichtsrecht (§ 122) und die Säumnisbeschwerde (§ 121c) stehen in `StVG.Gerichtsentscheidung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 119 bis 121a StVG (Ansuchen, Beschwerde, Frist, Zuständigkeit, Gericht) | `stvgBeschwerdefristWochenende`, `stvgBeschwerdefristAusfertigung`, `stvgBeschwerdeberechtigung`, `stvgEinspruchsfrist`, `stvgEinbringung`, `stvgBeschwerdeStichtage`, `stvgBeschwerdeGrenzfaelle`

namespace AustrianLawLean.StVG.Beschwerde

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge)
open AustrianLawLean.StVG.Geltung (fassungAb novelle2026)
open AustrianLawLean.StVG.Vollzugsbehoerden (Beschwerdegegner anstaltsleiterEntscheidet)

def standP119 : Datum := ⟨1970, 1, 1⟩
def standP120 : Datum := ⟨2014, 1, 1⟩
def standP121 : Datum := ⟨2018, 5, 25⟩
def standP121a : Datum := ⟨2014, 1, 1⟩

/-! ## § 119: Ansuchen -/

/-- § 119 Satz 1: Recht auf Ansuchen über den die eigene Person betreffenden Vollzug, in angemessener Form, mündlich oder schriftlich. Zu Ansuchen, die nicht den eigenen Vollzug betreffen, sagt der Satz nichts.
@key p119/t1/satz1 -/
def ansuchenBerechtigt (tag : Datum) (betrifftEigenenVollzug angemesseneForm : Wertung) : Option Folge :=
  (fassungAb standP119 standP119 tag).map fun _ =>
    match betrifftEigenenVollzug with
    | .nein => .nichtGeregelt
    | _ => Folge.wenn (Wertung.und betrifftEigenenVollzug angemesseneForm)

/-- An wen sich das Ansuchen richtet. -/
inductive Adressat where
  | naechstErreichbarerBediensteter
  | zustaendigerBediensteterZurHausordnungszeit
  deriving DecidableEq, Repr

/-- § 119 Satz 2: Unaufschiebbares an den nächsten erreichbaren Bediensteten, sonst zur Hausordnungszeit an den zuständigen.
@key p119/t1/satz2 -/
def ansuchenAn (tag : Datum) (keinAufschub : Bool) : Option Adressat :=
  (fassungAb standP119 standP119 tag).map fun _ => if keinAufschub then .naechstErreichbarerBediensteter else .zustaendigerBediensteterZurHausordnungszeit

/-! ## § 120: Beschwerde -/

/-- § 120 Abs 1 Satz 1 und 2: Beschwerde gegen jede die Rechte betreffende Entscheidung, Anordnung oder Verhalten; die Art der ärztlichen Behandlung nur nach § 122.
@key p120/abs1/satz1
@key p120/abs1/satz2 -/
def beschwerdeNachParagraph120 (tag : Datum) (betrifftRechteDesGefangenen : Wertung) (artDerAerztlichenBehandlung : Bool) : Option Folge :=
  (fassungAb standP120 standP120 tag).map fun _ =>
    if artDerAerztlichenBehandlung then .ausgeschlossen else Folge.wenn betrifftRechteDesGefangenen

/-- § 120 Abs 1 Satz 3: Die Beschwerde bezeichnet das Angefochtene und legt die Gründe dar, soweit sie nicht offenkundig sind.
@key p120/abs1/satz3 -/
def beschwerdeInhaltGenuegt (tag : Datum) (angefochtenesBezeichnet gruendeDargelegt gruendeOffenkundig : Bool) : Option Folge :=
  (fassungAb standP120 standP120 tag).map fun _ =>
    Folge.nurWenn (Wertung.ofBool (angefochtenesBezeichnet && (gruendeDargelegt || gruendeOffenkundig)))

/-- Ende einer Beschwerdefrist, je nach Lesart. -/
inductive Fristende where
  /-- Beide Lesarten geben denselben letzten Tag. -/
  | letzterTag (tag : Nat)
  /-- Ohne Verschiebung endet die Frist am ersten, mit § 33 Abs 2 AVG am zweiten Tag. -/
  | offen (ohneVerschiebung mitVerschiebung : Nat)
  /-- Die Frist läuft noch nicht (Ausfertigung verlangt, aber nicht zugestellt). -/
  | laeuftNichtNochKeineAusfertigung
  deriving DecidableEq, Repr

/-- Letzter Tag nach beiden Lesarten: rechnerisches Ende `ende`, mit § 33 Abs 2 AVG verschoben. -/
def fristendeAus (k : Fristende.Fristkalender) (ende : Nat) : Fristende :=
  let mit := (Fristende.Regel.avg33.ende k ende).spaet
  let fruehMit := (Fristende.Regel.avg33.ende k ende).frueh
  if fruehMit = ende ∧ mit = ende then .letzterTag ende else .offen ende mit

/-- Wann die Entscheidung bekannt wurde (Tage als Zählwerte seit 2000). -/
inductive Bekanntgabe where
  /-- Verkündet; mit dem Tag, an dem eine schriftliche Ausfertigung verlangt (wenn verlangt), und dem Tag ihrer Zustellung (wenn schon zugestellt). -/
  | verkuendet (am : Nat) (ausfertigungVerlangtAm ausfertigungZugestelltAm : Option Nat)
  /-- Zugestellt statt verkündet. -/
  | zugestellt (am : Nat)

/-- § 120 Abs 2 Satz 1 und 2: Die Beschwerde gegen eine Entscheidung spätestens am vierzehnten Tag nach Verkündung oder Zustellung;
wurde spätestens am dritten Tag nach der Verkündung eine Ausfertigung verlangt, zählt deren Zustellung.
`none`, wenn die Verkündung oder Zustellung vor dem 1. Jänner 2014 liegt.
@key p120/abs2/satz1
@key p120/abs2/satz2 -/
def beschwerdefristEnde (k : Fristende.Fristkalender) : Bekanntgabe → Option Fristende
  | .verkuendet v verlangt ausfertigung =>
    if v < Datum.toTag standP120 then none else
    match verlangt with
    | some a =>
      if a ≤ v + 3 then
        match ausfertigung with
        | some z => some (fristendeAus k (z + 14))
        | none => some .laeuftNichtNochKeineAusfertigung
      else some (fristendeAus k (v + 14))
    | none => some (fristendeAus k (v + 14))
  | .zugestellt z => if z < Datum.toTag standP120 then none else some (fristendeAus k (z + 14))

/-- Ist die Einbringung am Tag `tag` rechtzeitig? -/
def rechtzeitig : Fristende → Nat → Wertung
  | .letzterTag t, tag => Wertung.ofBool (decide (tag ≤ t))
  | .offen o m, tag => if tag ≤ o then .ja else if m < tag then .nein else .offen
  | .laeuftNichtNochKeineAusfertigung, _ => .ja

/-- § 120 Abs 2 Satz 3: In allen übrigen Fällen frühestens am ersten Tag nach Kenntnis des Beschwerdegrundes (außer bei Gefahr im Verzug), spätestens am vierzehnten.
@key p120/abs2/satz3 -/
def beschwerdeOhneEntscheidungRechtzeitig (k : Fristende.Fristkalender) (kenntnisTag einbringungsTag : Nat) (gefahrImVerzug : Wertung) : Option Wertung :=
  if kenntnisTag < Datum.toTag standP120 then none else
  let nichtZuFrueh :=
    if kenntnisTag < einbringungsTag then Wertung.ja
    else if einbringungsTag < kenntnisTag then Wertung.nein else gefahrImVerzug
  some (Wertung.und nichtZuFrueh (rechtzeitig (fristendeAus k (kenntnisTag + 14)) einbringungsTag))

/-- § 120 Abs 2 Satz 4: Nach ausdrücklichem Verzicht nach Zustellung oder Verkündung ist die Beschwerde nicht mehr zulässig.
@key p120/abs2/satz4 -/
def verzichtSchliesstAus (ausdruecklich nachZustellungOderVerkuendung : Bool) : Folge :=
  Folge.wenn (Wertung.ofBool (ausdruecklich && nachZustellungOderVerkuendung))

/-- § 120 Abs 2 Satz 5: Schriftlich oder mündlich zur festgesetzten Tageszeit beim zuständigen Bediensteten.
@key p120/abs2/satz5 -/
def einbringungsformGenuegt (schriftlich muendlichZurFestgesetztenZeit beimZustaendigenBediensteten : Bool) : Folge :=
  Folge.nurWenn (Wertung.ofBool ((schriftlich || muendlichZurFestgesetztenZeit) && beimZustaendigenBediensteten))

/-- § 120 Abs 3 Satz 2: Anstaltsleiter und Gericht können aufschiebende Wirkung zuerkennen, wenn keine zwingenden öffentlichen Interessen entgegenstehen und der Vollzug einen unverhältnismäßigen Nachteil brächte.
@key p120/abs3/satz2 -/
def aufschiebendeWirkungZuerkennbar (anstaltsleiterOderBeschwerdegericht : Bool) (zwingendeOeffentlicheInteressen unverhaeltnismaessigerNachteil : Wertung) : Folge :=
  Folge.nurWenn (Wertung.und (Wertung.ofBool anstaltsleiterOderBeschwerdegericht)
    (Wertung.und (Wertung.nicht zwingendeOeffentlicheInteressen) unverhaeltnismaessigerNachteil))

/-! ## § 116a: Einspruch gegen die Ordnungsstrafverfügung -/

/-- § 116a Abs 3 Satz 2 bis 4 und Abs 4 mit § 120 Abs 2 Satz 1 und 4 sinngemäß: Einspruch spätestens am vierzehnten Tag nach der nachweislichen Aushändigung (als Zustellung gelesen), nicht mehr nach ausdrücklichem Verzicht.
Fällt der letzte Tag auf einen freien Tag, ist die Folge in der Spanne der beiden Lesarten ‚offen‘. Die Form (§ 120 Abs 2 Satz 5) rechnet `einbringungsformGenuegt` und ist hier als eingehalten angenommen. `tag` ist der Tag, nach dessen Recht gerechnet wird; die Frist braucht eine Aushändigung ab 1. Jänner 2014.
@key p116a/abs3/satz3 -/
def einspruchNachFrist (k : Fristende.Fristkalender) (tag : Datum) (einspruchErhoben : Wertung) (aushaendigungTag einspruchTag : Nat)
    (ausdruecklichVerzichtet : Bool) : Option Ordnungsstrafverfahren.NachEinspruch :=
  (beschwerdefristEnde k (.zugestellt aushaendigungTag)).bind fun ende =>
    Ordnungsstrafverfahren.einspruchsFolge tag einspruchErhoben
      (Wertung.und (rechtzeitig ende einspruchTag) (Wertung.nicht (Wertung.ofBool ausdruecklichVerzichtet)))

/-! ## § 121: Entscheidung -/

/-- Wer über die Beschwerde entscheidet. -/
inductive Entscheider where
  | anstaltsleiter
  | vollzugsgericht
  deriving DecidableEq, Repr

/-- § 121 Abs 1: Über Beschwerden gegen Bedienstete der Anstaltsleiter; gegen den Anstaltsleiter (auch wegen Säumnis) das Vollzugsgericht, wenn er nicht selbst abhilft.
@key p121/abs1/satz1
@key p121/abs1/satz2 -/
def entscheider (tag : Datum) (g : Beschwerdegegner) (anstaltsleiterHilftAb : Bool) : Option Entscheider :=
  (fassungAb standP121 novelle2026 tag).map fun _ =>
    if anstaltsleiterEntscheidet g || anstaltsleiterHilftAb then .anstaltsleiter else .vollzugsgericht

/-- § 121 Abs 2 Satz 1: Soweit der Sachverhalt nicht genügend bekannt ist, sind Erhebungen anzustellen.
@key p121/abs2/satz1 -/
def erhebungenAnzustellen (tag : Datum) (sachverhaltGenuegendBekannt : Wertung) : Option Folge :=
  (fassungAb standP121 novelle2026 tag).map fun _ => Folge.wenn (Wertung.nicht sachverhaltGenuegendBekannt)

/-- § 121 Abs 2 Satz 2: Bei der Vorlage schließt der Anstaltsleiter einen Bericht an, soweit sich der Sachverhalt nicht aus den Akten ergibt.
@key p121/abs2/satz2 -/
def berichtAnzuschliessen (tag : Datum) (sachverhaltAusAktenErsichtlich : Wertung) : Option Folge :=
  (fassungAb standP121 novelle2026 tag).map fun _ => Folge.wenn (Wertung.nicht sachverhaltAusAktenErsichtlich)

/-- § 121 Abs 3: Der Beschwerdeführer ist zu hören, außer die Anhörung erscheint nach den Umständen nicht erforderlich, insbesondere weil der Sachverhalt geklärt ist oder die Beschwerde zur Gänze Erfolg hat.
@key p121/abs3 -/
def anhoerungImBeschwerdeverfahren (tag : Datum) (sachverhaltHinreichendGeklaert zurGaenzeStattgegeben sonstNichtErforderlich : Wertung) : Option Folge :=
  (fassungAb standP121 novelle2026 tag).map fun _ =>
    Folge.wenn (Wertung.nicht (Wertung.oder sachverhaltHinreichendGeklaert (Wertung.oder zurGaenzeStattgegeben sonstNichtErforderlich)))

/-- § 121 Abs 4 Satz 1 und 2: Die Verkündung wie beim Straferkenntnis (§ 116 Abs 4).
@key p121/abs4/satz1
@key p121/abs4/satz2 -/
def erkenntnisVerkuendungDurch (tag : Datum) (gegenDiePersonDesAnstaltsleiters : Bool) (organ : Ordnungsstrafverfahren.Organ) : Option Folge :=
  Ordnungsstrafverfahren.verkuendungDurch tag gegenDiePersonDesAnstaltsleiters organ

/-- § 121 Abs 4 Satz 3 und 4: Belehrung über die weitere Beschwerde; auf Verlangen schriftliche Ausfertigung.
@key p121/abs4/satz3
@key p121/abs4/satz4 -/
def nachVerkuendungPflichten (tag : Datum) (erkenntnisVerkuendet ausfertigungVerlangt : Bool) : Option (Folge × Folge) :=
  (fassungAb standP121 novelle2026 tag).map fun _ =>
    (Folge.wenn (Wertung.ofBool erkenntnisVerkuendet), Folge.wenn (Wertung.ofBool ausfertigungVerlangt))

/-- Wer an das Oberlandesgericht Wien gehen kann. -/
inductive Anfechtender where
  | strafgefangener
  | bundesministerFuerJustiz
  | andere
  deriving DecidableEq, Repr

/-- § 121 Abs 5: Gegen die Entscheidung des Vollzugsgerichts binnen sechs Wochen Beschwerde an das Oberlandesgericht Wien wegen Rechtswidrigkeit, für den Gefangenen und den Justizminister.
@key p121/abs5 -/
def beschwerdeAnOlgZulaessig (tag : Datum) (wer : Anfechtender) (rechtswidrigkeitGeltendGemacht : Bool) : Option Folge :=
  (fassungAb standP121 novelle2026 tag).map fun _ =>
    Folge.nurWenn (Wertung.ofBool (wer != .andere && rechtswidrigkeitGeltendGemacht))

/-- § 121 Abs 5: Letzter Tag der sechs Wochen ab Zustellung, nach beiden Lesarten zum freien Tag.
@key p121/abs5 -/
def olgFristEnde (k : Fristende.Fristkalender) (zustellungsTag : Nat) : Fristende := fristendeAus k (zustellungsTag + 42)

/-! ## § 121a: gerichtliches Beschwerdeverfahren -/

/-- § 121a Abs 1 Z 1: Berechtigt ist, wer behauptet, in einem subjektiven Recht nach diesem Gesetz verletzt zu sein.
@key p121a/abs1/satz1
@key p121a/abs1/z1 -/
def gerichtlichBeschwerdeberechtigt (tag : Datum) (behauptetVerletzungEinesSubjektivenRechts : Bool) : Option Folge :=
  (fassungAb standP121a novelle2026 tag).map fun _ => Folge.wenn (Wertung.ofBool behauptetVerletzungEinesSubjektivenRechts)

/-- Wo die Beschwerde eingebracht wird. -/
inductive Einbringungsort where
  /-- Bei der Behörde, gegen die sie sich richtet. -/
  | betroffeneBehoerde
  | zustaendigesGericht
  /-- Bei der Justizanstalt, in der die Strafe nach einer Strafvollzugsortsänderung vollzogen wird. -/
  | neueJustizanstalt
  | andereStelle
  deriving DecidableEq, Repr

/-- § 121a Abs 1 Z 2: Einzubringen bei der betroffenen Behörde; beim zuständigen Gericht genügt es, wenn innerhalb der Frist; nach einem Wechsel der Anstalt während des Verfahrens (seit 1. November 2026) auch in der neuen.
@key p121a/abs1/z2/satz1
@key p121a/abs1/z2/satz2
@key p121a/abs1/z2/satz3 -/
def einbringungRechtzeitig (tag : Datum) (ort : Einbringungsort) (innerhalbDerFrist : Wertung) (verfahrenAnhaengigMitOrtsaenderung : Bool) : Option Folge :=
  (fassungAb standP121a novelle2026 tag).map fun f =>
    match ort with
    | .betroffeneBehoerde => Folge.nurWenn innerhalbDerFrist
    | .zustaendigesGericht => Folge.wenn innerhalbDerFrist
    | .neueJustizanstalt =>
      match f with
      | .neu => if verfahrenAnhaengigMitOrtsaenderung then Folge.nurWenn innerhalbDerFrist else .nichtGeregelt
      | .alt => .nichtGeregelt
    | .andereStelle => .nichtGeregelt

/-- § 121a Abs 1 Z 2 Satz 4: Das Gericht leitet die bei ihm eingebrachte Beschwerde unverzüglich weiter.
@key p121a/abs1/z2/satz4 -/
def weiterleitungDurchGericht (tag : Datum) (ort : Einbringungsort) : Option Folge :=
  (fassungAb standP121a novelle2026 tag).map fun _ => if ort = .zustaendigesGericht then .besteht else .nichtGeregelt

/-- § 121a Abs 2: Erfordert die Beschwerde das Aufsichtsrecht, leitet das Gericht sie an die Vollzugsbehörde weiter.
@key p121a/abs2 -/
def weiterleitungZurAufsicht (tag : Datum) (aufsichtsrechtErforderlich : Wertung) : Option Folge :=
  (fassungAb standP121a novelle2026 tag).map fun _ => Folge.wenn aufsichtsrechtErforderlich

/-! ## Sätze -/

/-- Der Kalender der Beispiele: Feiertage nach ARG, Karfreitag offen. -/
def kalender : Fristende.Fristkalender := Fristende.argKalender

/-- Tageszahl eines Datums. -/
def t (j m d : Nat) : Nat := Datum.toTag ⟨j, m, d⟩

/-- § 120 Abs 2: Verkündet am Freitag, 4. Dezember 2026, endet die Frist am Freitag, 18. Dezember; verkündet am Samstag, 5. Dezember, ist der Samstag, 19. Dezember, der vierzehnte Tag.
Am Montag, 21. Dezember, hängt die Rechtzeitigkeit an der Lesart. -/
theorem stvgBeschwerdefristWochenende :
    beschwerdefristEnde kalender (.verkuendet (t 2026 12 4) none none) = some (.letzterTag (t 2026 12 18))
      ∧ beschwerdefristEnde kalender (.verkuendet (t 2026 12 5) none none) = some (.offen (t 2026 12 19) (t 2026 12 21))
      ∧ rechtzeitig (.offen (t 2026 12 19) (t 2026 12 21)) (t 2026 12 19) = .ja
      ∧ rechtzeitig (.offen (t 2026 12 19) (t 2026 12 21)) (t 2026 12 21) = .offen
      ∧ rechtzeitig (.offen (t 2026 12 19) (t 2026 12 21)) (t 2026 12 22) = .nein
      ∧ rechtzeitig (.letzterTag (t 2026 12 18)) (t 2026 12 18) = .ja ∧ rechtzeitig (.letzterTag (t 2026 12 18)) (t 2026 12 19) = .nein := by
  decide +kernel

/-- § 120 Abs 2 Satz 2 und 3: Am dritten Tag verlangt, zählt die Zustellung der Ausfertigung; am vierten Tag nicht. Ohne Entscheidung: nicht am Tag der Kenntnis. -/
theorem stvgBeschwerdefristAusfertigung :
    beschwerdefristEnde kalender (.verkuendet (t 2027 1 11) (some (t 2027 1 14)) none)
        = some .laeuftNichtNochKeineAusfertigung
      ∧ beschwerdefristEnde kalender (.verkuendet (t 2027 1 11) (some (t 2027 1 15)) none)
        = some (.letzterTag (t 2027 1 25))
      ∧ beschwerdefristEnde kalender (.verkuendet (t 2027 1 11) (some (t 2027 1 14)) (some (t 2027 1 20)))
        = some (.letzterTag (t 2027 2 3))
      ∧ beschwerdeOhneEntscheidungRechtzeitig kalender (t 2027 1 11) (t 2027 1 11) .nein = some .nein
      ∧ beschwerdeOhneEntscheidungRechtzeitig kalender (t 2027 1 11) (t 2027 1 11) .ja = some .ja
      ∧ beschwerdeOhneEntscheidungRechtzeitig kalender (t 2027 1 11) (t 2027 1 12) .nein = some .ja
      ∧ beschwerdeOhneEntscheidungRechtzeitig kalender (t 2027 1 11) (t 2027 1 26) .ja = some .nein
      ∧ beschwerdefristEnde kalender (.verkuendet (t 2013 12 31) none none) = none
      ∧ beschwerdefristEnde kalender (.zugestellt (t 2013 12 31)) = none
      ∧ beschwerdeOhneEntscheidungRechtzeitig kalender (t 2013 12 31) (t 2014 1 2) .nein = none := by
  decide +kernel

/-- § 116a Abs 3 und 4: Ausgehändigt am Montag, 4. Jänner 2027, ist der Einspruch bis 18. Jänner rechtzeitig. Ausgehändigt am 11. Dezember 2026, fällt der vierzehnte Tag auf den 25. Dezember (Feiertag): am Montag, 28. Dezember, hängt es an der Lesart, am 29. ist er verspätet. -/
theorem stvgEinspruchsfrist :
    einspruchNachFrist kalender ⟨2027, 1, 18⟩ .ja (t 2027 1 4) (t 2027 1 18) false = some .ordnungsstrafverfahrenEinleiten
      ∧ einspruchNachFrist kalender ⟨2027, 1, 19⟩ .ja (t 2027 1 4) (t 2027 1 19) false = some .verfuegungVollziehen
      ∧ einspruchNachFrist kalender ⟨2027, 1, 18⟩ .nein (t 2027 1 4) (t 2027 1 18) false = some .verfuegungVollziehen
      ∧ einspruchNachFrist kalender ⟨2027, 1, 18⟩ .ja (t 2027 1 4) (t 2027 1 5) true = some .verfuegungVollziehen
      ∧ einspruchNachFrist kalender ⟨2026, 12, 29⟩ .ja (t 2026 12 11) (t 2026 12 25) false = some .ordnungsstrafverfahrenEinleiten
      ∧ einspruchNachFrist kalender ⟨2026, 12, 29⟩ .ja (t 2026 12 11) (t 2026 12 28) false = some .offen
      ∧ einspruchNachFrist kalender ⟨2026, 12, 29⟩ .ja (t 2026 12 11) (t 2026 12 29) false = some .verfuegungVollziehen
      ∧ einspruchNachFrist kalender ⟨2027, 1, 1⟩ .ja (t 2013 12 31) (t 2014 1 2) false = none := by
  decide +kernel

/-- § 119, § 120 Abs 1 und Abs 3, § 121 Abs 1: Berechtigung, Inhalt, Zuständigkeit. -/
theorem stvgBeschwerdeberechtigung :
    beschwerdeNachParagraph120 ⟨2026, 12, 23⟩ .ja false = some .besteht ∧ beschwerdeNachParagraph120 ⟨2026, 12, 23⟩ .ja true = some .ausgeschlossen
      ∧ beschwerdeNachParagraph120 ⟨2013, 12, 31⟩ .ja false = none
      ∧ beschwerdeInhaltGenuegt ⟨2026, 12, 23⟩ true false false = some .ausgeschlossen
      ∧ beschwerdeInhaltGenuegt ⟨2026, 12, 23⟩ true false true = some .nichtAusgeschlossen
      ∧ verzichtSchliesstAus true false = .ausgeschlossen ∧ verzichtSchliesstAus true true = .besteht
      ∧ einbringungsformGenuegt false true false = .ausgeschlossen
      ∧ aufschiebendeWirkungZuerkennbar true .ja .ja = .ausgeschlossen ∧ aufschiebendeWirkungZuerkennbar true .nein .ja = .nichtAusgeschlossen
      ∧ entscheider ⟨2026, 12, 23⟩ .bediensteter false = some .anstaltsleiter
      ∧ entscheider ⟨2026, 12, 23⟩ .anstaltsleiter false = some .vollzugsgericht
      ∧ entscheider ⟨2026, 12, 23⟩ .anstaltsleiter true = some .anstaltsleiter
      ∧ ansuchenAn ⟨2026, 12, 23⟩ true = some .naechstErreichbarerBediensteter
      ∧ ansuchenBerechtigt ⟨2026, 12, 23⟩ .ja .nein = some .ausgeschlossen
      ∧ ansuchenBerechtigt ⟨2026, 12, 23⟩ .ja .ja = some .besteht
      ∧ ansuchenBerechtigt ⟨2026, 12, 23⟩ .nein .ja = some .nichtGeregelt
      ∧ ansuchenBerechtigt ⟨2026, 12, 23⟩ .offen .ja = some .offen := by
  decide +kernel

/-- §§ 121 Abs 2 bis 5 und 121a: Verfahren, sechs Wochen, Einbringung. -/
theorem stvgEinbringung :
    einbringungRechtzeitig ⟨2026, 11, 1⟩ .zustaendigesGericht .ja false = some .besteht
      ∧ einbringungRechtzeitig ⟨2026, 11, 1⟩ .zustaendigesGericht .nein false = some .ausgeschlossen
      ∧ einbringungRechtzeitig ⟨2026, 11, 1⟩ .neueJustizanstalt .ja true = some .nichtAusgeschlossen
      ∧ einbringungRechtzeitig ⟨2026, 10, 31⟩ .neueJustizanstalt .ja true = some .nichtGeregelt
      ∧ weiterleitungDurchGericht ⟨2026, 12, 23⟩ .zustaendigesGericht = some .besteht
      ∧ weiterleitungZurAufsicht ⟨2026, 12, 23⟩ .nein = some .ausgeschlossen
      ∧ gerichtlichBeschwerdeberechtigt ⟨2026, 12, 23⟩ false = some .ausgeschlossen
      ∧ olgFristEnde kalender (t 2027 1 11) = .letzterTag (t 2027 2 22)
      ∧ beschwerdeAnOlgZulaessig ⟨2026, 12, 23⟩ .andere true = some .ausgeschlossen
      ∧ beschwerdeAnOlgZulaessig ⟨2026, 12, 23⟩ .bundesministerFuerJustiz true = some .nichtAusgeschlossen
      ∧ anhoerungImBeschwerdeverfahren ⟨2026, 12, 23⟩ .nein .nein .nein = some .besteht
      ∧ anhoerungImBeschwerdeverfahren ⟨2026, 12, 23⟩ .ja .nein .nein = some .ausgeschlossen
      ∧ erhebungenAnzustellen ⟨2026, 12, 23⟩ .nein = some .besteht ∧ berichtAnzuschliessen ⟨2026, 12, 23⟩ .ja = some .ausgeschlossen
      ∧ erkenntnisVerkuendungDurch ⟨2026, 12, 23⟩ true .anstaltsleiter = some .ausgeschlossen
      ∧ nachVerkuendungPflichten ⟨2026, 12, 23⟩ true false = some (.besteht, .ausgeschlossen) := by
  decide +kernel

/-- Stichtage: Am Tag vor dem ältesten gelesenen Stand gibt keine Funktion eine Antwort, am ersten Tag dieses Standes schon. -/
theorem stvgBeschwerdeStichtage :
    (ansuchenBerechtigt ⟨1969, 12, 31⟩ .ja .ja).isNone = true ∧ (ansuchenBerechtigt ⟨1970, 1, 1⟩ .ja .ja).isSome = true
      ∧ (ansuchenAn ⟨1969, 12, 31⟩ true).isNone = true ∧ (ansuchenAn ⟨1970, 1, 1⟩ true).isSome = true
      ∧ (beschwerdeNachParagraph120 ⟨2013, 12, 31⟩ .ja true).isNone = true ∧ (beschwerdeNachParagraph120 ⟨2014, 1, 1⟩ .ja true).isSome = true
      ∧ (beschwerdeInhaltGenuegt ⟨2013, 12, 31⟩ true true true).isNone = true ∧ (beschwerdeInhaltGenuegt ⟨2014, 1, 1⟩ true true true).isSome = true
      ∧ (entscheider ⟨2018, 5, 24⟩ .bediensteter true).isNone = true ∧ (entscheider ⟨2018, 5, 25⟩ .bediensteter true).isSome = true
      ∧ (erhebungenAnzustellen ⟨2018, 5, 24⟩ .ja).isNone = true ∧ (erhebungenAnzustellen ⟨2018, 5, 25⟩ .ja).isSome = true
      ∧ (berichtAnzuschliessen ⟨2018, 5, 24⟩ .ja).isNone = true ∧ (berichtAnzuschliessen ⟨2018, 5, 25⟩ .ja).isSome = true
      ∧ (anhoerungImBeschwerdeverfahren ⟨2018, 5, 24⟩ .ja .ja .ja).isNone = true ∧ (anhoerungImBeschwerdeverfahren ⟨2018, 5, 25⟩ .ja .ja .ja).isSome = true
      ∧ (nachVerkuendungPflichten ⟨2018, 5, 24⟩ true true).isNone = true ∧ (nachVerkuendungPflichten ⟨2018, 5, 25⟩ true true).isSome = true
      ∧ (beschwerdeAnOlgZulaessig ⟨2018, 5, 24⟩ .strafgefangener true).isNone = true ∧ (beschwerdeAnOlgZulaessig ⟨2018, 5, 25⟩ .strafgefangener true).isSome = true
      ∧ (gerichtlichBeschwerdeberechtigt ⟨2013, 12, 31⟩ true).isNone = true ∧ (gerichtlichBeschwerdeberechtigt ⟨2014, 1, 1⟩ true).isSome = true
      ∧ (einbringungRechtzeitig ⟨2013, 12, 31⟩ .betroffeneBehoerde .ja true).isNone = true ∧ (einbringungRechtzeitig ⟨2014, 1, 1⟩ .betroffeneBehoerde .ja true).isSome = true
      ∧ (weiterleitungDurchGericht ⟨2013, 12, 31⟩ .betroffeneBehoerde).isNone = true ∧ (weiterleitungDurchGericht ⟨2014, 1, 1⟩ .betroffeneBehoerde).isSome = true
      ∧ (weiterleitungZurAufsicht ⟨2013, 12, 31⟩ .ja).isNone = true ∧ (weiterleitungZurAufsicht ⟨2014, 1, 1⟩ .ja).isSome = true := by
  decide +kernel

/-- Grenzfälle: Adressat eines Ansuchens, erster Tag des Standes, 14 Tage ab Zustellung, Form der Einbringung und Absehen von der Anhörung. -/
theorem stvgBeschwerdeGrenzfaelle :
    ansuchenAn ⟨2027, 1, 1⟩ true = some .naechstErreichbarerBediensteter
      ∧ ansuchenAn ⟨2027, 1, 1⟩ false = some .zustaendigerBediensteterZurHausordnungszeit
      ∧ (beschwerdefristEnde kalender (.verkuendet (t 2014 1 1) none none)).isSome = true
      ∧ (beschwerdefristEnde kalender (.zugestellt (t 2014 1 1))).isSome = true
      ∧ beschwerdefristEnde kalender (.zugestellt (t 2027 1 4)) = some (.letzterTag (t 2027 1 18))
      ∧ rechtzeitig .laeuftNichtNochKeineAusfertigung (t 2027 1 4) = .ja
      ∧ (beschwerdeOhneEntscheidungRechtzeitig kalender (t 2014 1 1) (t 2014 1 2) .nein).isSome = true
      ∧ beschwerdeOhneEntscheidungRechtzeitig kalender (t 2027 1 11) (t 2027 1 10) .ja = some .nein
      ∧ beschwerdeOhneEntscheidungRechtzeitig kalender (t 2027 1 11) (t 2027 1 25) .nein = some .ja
      ∧ einbringungsformGenuegt true false true = .nichtAusgeschlossen
      ∧ einbringungsformGenuegt false true true = .nichtAusgeschlossen
      ∧ einbringungsformGenuegt false false true = .ausgeschlossen
      ∧ anhoerungImBeschwerdeverfahren ⟨2027, 1, 1⟩ .nein .ja .nein = some .ausgeschlossen := by
  decide +kernel

end AustrianLawLean.StVG.Beschwerde
