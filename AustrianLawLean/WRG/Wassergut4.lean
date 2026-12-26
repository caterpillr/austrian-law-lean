import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ABGB.ZuwachsNatuerlich

/-!
# Wasserrechtsgesetz 1959: Öffentliches Wassergut, Benutzungsberechtigung, Überfuhren (§§ 4 bis 6 WRG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, WRG (Gesetzesnummer `10010290`): § 4 (`NOR40067028`), § 5 (`NOR12141147`), § 6 (`NOR12141148`). § 4 gilt in dieser Fassung seit 11. August 2005 (frühere Fassung von 1990, `NOR12130539`, gelesen: ohne Abs 3a und mit „ökologischen Funktionsfähigkeit“ in Abs 2 lit a). Das Modell rechnet mit dem geltenden Text.

Zitate:
* **§ 4 WRG:**
  * § 4 Abs 1 Satz 1: „Wasserführende und verlassene Bette öffentlicher Gewässer sowie deren Hochwasserabflußgebiet (§ 38) sind öffentliches Wassergut, wenn der Bund als Eigentümer in den öffentlichen Büchern eingetragen ist.“
  * § 4 Abs 1 Satz 2: „Sie gelten aber bis zum Beweis des Gegenteiles auch dann als öffentliches Wassergut, wenn sie wegen ihrer Eigenschaft als öffentliches Gut in kein öffentliches Buch aufgenommen sind oder in den öffentlichen Büchern ihre Eigenschaft als öffentliches Gut zwar ersichtlich gemacht (§ 12 des Allgemeinen Grundbuchsanlegungsgesetzes, BGBl. Nr. 2/1930), aber kein Eigentümer eingetragen ist.“
  * § 4 Abs 2 Satz 1: „Öffentliches Wassergut dient unter Bedachtnahme auf den Gemeingebrauch (§ 8) insbesondere“
  * § 4 Abs 2 lit a: „der Erhaltung des ökologischen Zustands der Gewässer,“
  * § 4 Abs 2 lit b: „dem Schutz ufernaher Grundwasservorkommen,“
  * § 4 Abs 2 lit c: „dem Rückhalt und der Abfuhr von Hochwasser, Geschiebe und Eis,“
  * § 4 Abs 2 lit d: „der Instandhaltung der Gewässer sowie der Errichtung und Instandhaltung von Wasserbauten und gewässerkundlicher Einrichtungen,“
  * § 4 Abs 2 lit e: „der Erholung der Bevölkerung.“
  * § 4 Abs 3: „Eisenbahngrundstücke sowie Grundstücke, die zu einer öffentlichen Straßen- oder Wegeanlage gehören oder in der Verwaltung eines Bundesbetriebes stehen, zählen nicht zum öffentlichen Wassergut.“
  * § 4 Abs 3a Satz 1: „Flächen gemäß Abs. 1, die die Österreichische Bundesforste AG im eigenen oder fremden Namen verwaltet, sind nicht öffentliches Wassergut.“
  * § 4 Abs 3a Satz 2: „Sie sind öffentlichem Wassergut jedoch insoweit gleichzuhalten, als die Abs. 2, 6, 8 und 9 sinngemäß gelten.“
  * § 4 Abs 4: „Wasserführende und verlassene Bette öffentlicher Gewässer sowie deren Hochwasserabflußgebiet (§ 38), die den in Abs. 2 genannten Zwecken dienlich sein können, werden öffentliches Wassergut, sobald der Bund Eigentum an diesen Flächen erwirbt; dies gilt nicht für Grundstücke nach Abs. 3.“
  * § 4 Abs 5: „Das Eigentum an Inseln, die in einem Gewässerbett entstehen, das zum öffentlichen Wassergut gehört, ist dem Bund auch dann vorbehalten, wenn die Insel nicht in einem schiffbaren Fluß (§ 407 ABGB) entsteht.“
  * § 4 Abs 6: „Durch Ersitzung kann das Eigentum oder ein anderes dingliches Recht am öffentlichen Wassergut nicht mehr erworben werden.“
  * § 4 Abs 7: „§ 12 Abs. 2 des Allgemeinen Grundbuchsanlegungsgesetzes bleibt unberührt.“
  * § 4 Abs 8 Satz 1: „Bei den zum öffentlichen Wassergut gehörenden Liegenschaften ist unbeschadet der für die Veräußerung oder Belastung von unbeweglichem Bundesvermögen geltenden Vorschriften bei sonstiger Nichtigkeit des Rechtsaktes“
  * § 4 Abs 8 Strich 1: „die Übertragung des Eigentums erst nach bescheidmäßiger Feststellung der dauernden Entbehrlichkeit für die mit der Widmung als öffentliches Wassergut verbundenen Zwecke (Ausscheidung),“
  * § 4 Abs 8 Strich 2: „die Einräumung eines anderen dinglichen Rechtes erst nach bescheidmäßiger Feststellung, daß hiedurch keine Beeinträchtigung der Widmungszwecke (Abs. 2) eintritt,“
  * § 4 Abs 8 Schlussteil: „zulässig.“
  * § 4 Abs 9 Satz 1: „Feststellungsbescheide nach Abs. 8 sind vom Landeshauptmann zu erlassen.“
  * § 4 Abs 9 Satz 2: „Parteien sind der Bund sowie derjenige, der einen Rechtstitel für den Erwerb der beanspruchten Liegenschaft besitzt.“
  * § 4 Abs 10: „Für wasserführende und verlassene Bette öffentlicher Gewässer sowie deren Hochwasserabflußgebiet (§ 38), die den in Abs. 2 genannten Zwecken dienlich sein können, aber nach Abs. 3 verwaltet werden, gelten die Abs. 6, 8 und 9 sinngemäß.“
* **§ 5 WRG:**
  * § 5 Abs 1 Satz 1: „Die Benutzung der öffentlichen Gewässer ist innerhalb der durch die Gesetze gezogenen Schranken jedermann gestattet.“
  * § 5 Abs 1 Satz 2: „Bezieht sich die Benutzung jedoch lediglich auf das Bett und geht sie hiebei über den Gemeingebrauch (§ 8) hinaus, so ist jedenfalls die Einwilligung des Grundeigentümers erforderlich.“
  * § 5 Abs 2: „Die Benutzung der Privatgewässer steht mit den durch Gesetz oder durch besondere Rechtstitel begründeten Beschränkungen denjenigen zu, denen sie gehören.“
* **§ 6 WRG:**
  * § 6 Abs 1: „Für die Benutzung der Gewässer zur Schiff- und Floßfahrt gelten die jeweils hiefür bestehenden besonderen Bestimmungen.“
  * § 6 Abs 2: „Die Errichtung von Überfuhranlagen bedarf unbeschadet einer sonst erforderlichen Genehmigung auch der wasserrechtlichen Bewilligung, insofern es sich um Anlagen der im § 38 bezeichneten Art handelt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. 12. 2026: Justiz, `WRG §4` (27 Treffer, zehn gelesen), `WRG §5` (13 Treffer, zehn gelesen), `WRG §6` (2 Treffer, beide gelesen). VwGH `WRG 1959 §4` (33 Treffer, die ersten zehn geholt), VfGH `WRG 1959 §4` (Treffer zur Bundesverwaltung und zu einer Verordnung, nicht einschlägig).

* **§ 4 Abs 6, OGH RS0049646** (`ECLI:AT:OGH0002:1980:RS0049646`): »Seit 01.11.1934 kann durch Ersitzung Eigentum am öffentlichen Wassergut nicht mehr erworben werden, es müssen aber zuvor erworbene Rechte voll gewahrt werden. Durch Ablauf der Ersitzungszeit am 01.11.1934 bereits erworbene Rechte können daher auch heute noch geltend gemacht werden. Ersitzungszeiten, die zu diesem Zeitpunkt zwar begonnen, aber noch nicht abgelaufen waren, können hingegen nicht mehr vollendet werden.« Damit ist „nicht mehr“ datiert: seit 1. November 1934 (`ersitzung`).
* **§ 4 Abs 1, OGH RS0127046** (`ECLI:AT:OGH0002:2011:RS0127046`): »Nach der Legaldefinition des § 4 Abs 1 Satz 1 WRG 1934 bzw WRG 1959 ist alleinige Voraussetzung für die Qualifikation als öffentliches Wassergut der Umstand, dass es sich um ein wasserführendes oder verlassenes Bett eines öffentlichen Gewässers handelt und der Bund(esschatz) als Eigentümer in den öffentlichen Büchern eingetragen ist. Es besteht auch kein Anlass dafür, zwischen dem verlassenen Bett eines öffentlichen Gewässers und solchen Grundflächen zu unterscheiden, die nur deshalb nicht mehr von Wasser bedeckt sind, weil sie auf das Niveau des umliegenden Uferbereichs angeschüttet wurden.« Für Abs 1 genügen Bett und Eintragung des Bundes (`stellung`).
* **§ 4 Abs 8, OGH RS0134373** (`ECLI:AT:OGH0002:2023:RS0134373`): »Die Einräumung eines Notwegs unter Inanspruchnahme einer Liegenschaft, die zum öffentlichen Wassergut gehört, fällt nicht unter § 4 Abs 8 zweiter Fall WRG. Der Notweg darf daher nicht unter der aufschiebenden Bedingung einer bescheidmäßigen Feststellung nach dieser Bestimmung eingeräumt werden.« Ein Notweg fällt nicht unter den zweiten Strich (`Rechtsakt.notweg`).
* **§ 4 Abs 1 und 4, OGH RS0082097** (`ECLI:AT:OGH0002:1993:RS0082097`): »Auch nach der Neufassung des § 4 WRG durch die Wasserrechtsgesetz-Novelle 1990 sind die Grenzen zwischen dem wasserführenden oder verlassenen Bett eines öffentlichen Gewässers und den anrainenden Grundstücken anderer Eigentümer als des Bundes nach dem regelmäßig wiederkehrenden, also dem ordentlichen Höchstwasserstand zu ziehen; auf außergewöhnliche, demnach auf weit über die Durchschnittswerte hinausgehende Niederschläge zurückzuführende Hochwasserstände ist dagegen nicht Bedacht zu nehmen. Die bestehende Eigentumsordnung sollte durch die Wasserrechtsgesetz-Novelle 1990 nicht angetastet werden. Zweck der Neufassung des § 4 WRG war einerseits die "Klarstellung", dass auch das im § 38 Abs 3 WRG umschriebene Hochwasserabflußgebiet öffentliches Wassergut ist, sofern nur der Bund Eigentümer der davon betroffenen Grundflächen ist (§ 4 Abs 1 WRG), bzw andererseits die gesetzliche Anordnung, dass wasserführende bzw verlassene Bette öffentlicher Gewässer sowie deren Hochwasserabflussgebiete mit dem Erwerb des Eigentums an solche Flächen durch den Bund öffentliches Wassergut werden, soweit sie einem der im § 4 Abs 2 WRG beispielhaft aufgezählten Zwecke - darunter auch die Abfuhr von Hochwässern - dienen können, ohne dass es eines eigenen Widmungsaktes bedürfte (§ 4 Abs 4 WRG).« Zur Grenze nach dem ordentlichen Höchstwasserstand; die Grenzziehung ist nicht modelliert.
* **§ 4 Abs 6, OGH RS0130604** (`ECLI:AT:OGH0002:2015:RS0130604`): »Bei der 1885 durch Regulierung am Wörthersee trocken gelegten Landfläche handelt es sich um Regulierungsneugrund im Sinne des § 47 Krnt LWRG. Eine solche künstlich hergestellte Landfläche ist kein verlassenes Wasserbett im Sinne des § 4 Abs 1 WRG. Damit steht einer Ersitzung des Eigentums an dieser Fläche das Verbot nach § 4 Abs 6 WRG 1959 (zuvor § 4 Abs 5 WRG 1934) nicht entgegen.« Künstlich gewonnenes Land ist kein verlassenes Wasserbett; das steht in der Eingabe `bett`.
* **§ 5 Abs 1 Satz 2, OGH RS0120047** (`ECLI:AT:OGH0002:2005:RS0120047`): »Die nach §38 Abs1 WRG für die Errichtung eines Stegs erforderliche wasserrechtliche Bewilligung kann aus dem Grund des §5 Abs1 Satz2 WRG nur bei Vorliegen der zivilrechtlichen Einwilligung durch den Verwalter des öffentlichen Wasserguts erteilt werden, ohne dass die Gründe, aus denen der Verwalter des öffentlichen Wasserguts die zivilrechtliche Einwilligung versagt, im wasserrechtlichen Verfahren von Interesse wären (VwGH93/07/0144).« Die Zustimmung des Verwalters ist auch für die Bewilligung nach § 38 nötig.
* **§ 5 Abs 1 Satz 2, OGH RS0118676** (`ECLI:AT:OGH0002:2004:RS0118676`): »Gewerblich geführte Canyoning-Touren gehen über den "großen" Gemeingebrauch des § 8 Abs 1 WRG hinaus und bedürfen daher zu ihrer Durchführung der Zustimmung des Grundeigentümers.« Gewerbliches Canyoning geht über den Gemeingebrauch hinaus.
* **§ 4 Abs 6, VwGH 2005/03/0084** (23. 10. 2008, `ECLI:AT:VWGH:2008:2005030084.X04`): »Seit dem Inkrafttreten des Wasserrechtsgesetzes 1934 (1. November 1934) ist der Erwerb von dinglichen Rechten am öffentlichen Wassergut durch Ersitzung ausgeschlossen (§ 4 Abs 6 WRG)« Bestätigt die Grenze (`ersitzung`).
* **§ 4 Abs 9, VwGH 93/07/0119** (11. 7. 1996, `ECLI:AT:VWGH:1996:1993070119.X02`): »Rechtstitel für den Erwerb iSd § 4 Abs 9 WRG sind nur Rechtsgeschäfte mit (und solche ersetzende Hoheitsakte gegenüber) dem Träger des öffentlichen Wassergutes« Was ein Rechtstitel ist, bleibt Eingabe (`istPartei`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Insel im Gewässerbett (§ 4 Abs 5 gegen § 407 ABGB):** § 407 ABGB gibt die neue Insel auf einem nicht schiffbaren Gewässer den Uferanliegern; § 4 Abs 5 WRG behält sie im öffentlichen Wassergut dem Bund vor. Das WRG nennt § 407 und ordnet den Vorbehalt „auch dann“ an; das Modell lässt ihn vorgehen (`insel_im_wassergut_bundesvorbehalt`). Entsteht die Insel nicht neu, sondern durch Teilung in Arme, Austrocknung oder Überschwemmung, bleibt es bei § 408 ABGB.

## Annahmen

* `bett` sagt, ob die Fläche wasserführendes oder verlassenes Bett eines öffentlichen Gewässers oder dessen Hochwasserabflussgebiet ist; Verwaltung und Grundbuch sind Eingaben. Ein Grundstück kann nur eine der Verwaltungen der Eingabe `Verwaltung` haben.
* „nicht mehr erworben“ (Abs 6): Ersitzungszeiten, die vor dem 1. November 1934 abgelaufen sind, wirken weiter (OGH RS0049646). Für den Tag selbst stehen ‚am 01.11.1934 bereits erworben‘ und ‚seit 01.11.1934 nicht mehr‘ nebeneinander (`offen`). `nichtAusgeschlossen` heißt nur: § 4 Abs 6 steht nicht entgegen; Besitz und übrige Voraussetzungen sind nicht geprüft.
* Abs 3a Satz 2 und Abs 10 ordnen die sinngemäße Anwendung an; das Modell nennt die Absätze, die gelten, und rechnet Abs 6 und 8 mit.

## Befunde

* **Befund in Alltagssprache (`ersitzung_grenze_1934`):** Am öffentlichen Wassergut kann man seit 1. November 1934 nichts mehr ersitzen; für genau diesen Tag ist es offen.
* **Befund in Alltagssprache (`insel_nur_bei_neubildung_vorbehalten`):** Der Bund bekommt eine Insel nur, wenn sie im Bett neu entsteht; wer durch eine Teilung des Flusses abgeschnitten wird, behält sein Grundstück.
* **Vermutung ohne Grundbuch (`nicht_aufgenommen_vermutet`):** Ein Bett, das als öffentliches Gut in kein Grundbuch aufgenommen ist, gilt bis zum Gegenbeweis als öffentliches Wassergut.
* **Drei Ausnahmen mit verschiedenen Folgen (`ausnahmen_verschiedene_folgen`):** Eisenbahn-, Straßen- und Bundesbetriebsgrundstücke zählen nicht; dienen sie den Zwecken, gelten Abs 6, 8 und 9 sinngemäß (Abs 10). Flächen der Österreichischen Bundesforste AG sind nicht öffentliches Wassergut, aber ihm in den Abs 2, 6, 8 und 9 gleichgehalten.
* **Veräußerung ohne Bescheid ist nichtig (`veraeusserung_ohne_bescheid_nichtig`).**

## Nicht modelliert

* Die Zwecke des Abs 2 (nur als Eingabe `dienlich`), § 12 Abs 2 des Allgemeinen Grundbuchsanlegungsgesetzes, § 38 (Hochwasserabflussgebiet, siehe `WRG.BautenAmWasser38`), die Schiff- und Floßfahrt nach den besonderen Bestimmungen (§ 6 Abs 1).
* @nicht-modelliert p4/abs2/satz1: Zweckbeschreibung; das Modell führt „dienlich“ als Eingabe
* @nicht-modelliert p4/abs2/lita: Zweck ohne eigene Rechtsfolge (Eingabe `dienlich`)
* @nicht-modelliert p4/abs2/litb: Zweck ohne eigene Rechtsfolge (Eingabe `dienlich`)
* @nicht-modelliert p4/abs2/litc: Zweck ohne eigene Rechtsfolge (Eingabe `dienlich`)
* @nicht-modelliert p4/abs2/litd: Zweck ohne eigene Rechtsfolge (Eingabe `dienlich`)
* @nicht-modelliert p4/abs2/lite: Zweck ohne eigene Rechtsfolge (Eingabe `dienlich`)
* @nicht-modelliert p4/abs7: Verweis, § 12 Abs 2 AllGAG bleibt unberührt
* @nicht-modelliert p4/abs9/satz1: Zuständigkeit des Landeshauptmanns ohne prüfbare Voraussetzung
* @nicht-modelliert p5/abs1/satz1: Grundsatz der freien Benutzung innerhalb der Schranken der Gesetze; die Schranken stehen in den §§ 8 ff
* @nicht-modelliert p5/abs2: Verweis auf die Beschränkungen durch Gesetz und besondere Rechtstitel; die Einordnung als bestehendes Recht steht in `WRG.Bewilligung.istBestehendesRecht`
* @nicht-modelliert p6/abs1: Verweis auf die besonderen Bestimmungen der Schifffahrt und Floßfahrt

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4 bis 6 WRG: öffentliches Wassergut, Ersitzung, Veräußerung, Inseln, Bettbenutzung, Überfuhren; OGH RS0049646 | `nicht_aufgenommen_vermutet`, `veraeusserung_ohne_bescheid_nichtig`, `insel_im_wassergut_bundesvorbehalt`

namespace AustrianLawLean.WRG.Wassergut4

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ABGB.ZuwachsNatuerlich (Entstehung Lage Zuordnung407 insel407 bleibtEigentum408)

/-- Wer das Grundstück verwaltet, soweit § 4 Abs 3 und 3a unterscheiden. -/
inductive Verwaltung where
  /-- Keine der Sonderverwaltungen. -/
  | allgemein
  /-- Eisenbahngrundstück, öffentliche Straßen- oder Wegeanlage oder Bundesbetrieb (Abs 3). -/
  | bahnStrasseBundesbetrieb
  /-- Von der Österreichischen Bundesforste AG verwaltet (Abs 3a). -/
  | bundesforste
  deriving DecidableEq, Repr

/-- Der Stand im Grundbuch (§ 4 Abs 1). -/
inductive Buch where
  /-- Der Bund ist als Eigentümer eingetragen. -/
  | bundEingetragen
  /-- Wegen der Eigenschaft als öffentliches Gut in kein öffentliches Buch aufgenommen. -/
  | nichtAufgenommenOeffentlichesGut
  /-- Eigenschaft als öffentliches Gut ersichtlich, aber kein Eigentümer eingetragen. -/
  | ersichtlichOhneEigentuemer
  /-- Anderes (etwa eine andere Person eingetragen). -/
  | anders
  deriving DecidableEq, Repr

/-- Die Stellung eines Grundstücks nach § 4. -/
inductive Stellung where
  /-- Öffentliches Wassergut. -/
  | wassergut
  /-- Gilt bis zum Beweis des Gegenteiles als öffentliches Wassergut (Abs 1 Satz 2). -/
  | vermutetWassergut
  /-- Kein Wassergut, den Abs 2, 6, 8 und 9 aber gleichgehalten (Abs 3a). -/
  | bundesforsteGleichgehalten
  /-- Kein Wassergut nach Abs 3; Abs 6, 8 und 9 gelten sinngemäß (Abs 10). -/
  | ausgenommenMitAbs10
  /-- Kein öffentliches Wassergut und keine der Erstreckungen. -/
  | keines
  /-- Nach den Angaben offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Angaben zu einem Grundstück. -/
structure Flaeche where
  /-- Wasserführendes oder verlassenes Bett eines öffentlichen Gewässers oder dessen Hochwasserabflussgebiet. -/
  bett : Wertung
  /-- Verwaltung im Sinn der Abs 3 und 3a. -/
  verwaltung : Verwaltung
  /-- Stand im Grundbuch. -/
  buch : Buch
  /-- Das Gegenteil der Vermutung des Abs 1 Satz 2 ist bewiesen. -/
  gegenbeweis : Bool
  /-- Die Fläche kann den in Abs 2 genannten Zwecken dienlich sein. -/
  dienlich : Wertung
  /-- Der Bund erwirbt das Eigentum an der Fläche (Abs 4). -/
  bundErwirbt : Bool
  deriving DecidableEq, Repr

/-- § 4 Abs 1, 3, 3a, 4 und 10 WRG: Die Stellung der Fläche.
    @key p4/abs1/satz1
    @key p4/abs1/satz2
    @key p4/abs3
    @key p4/abs3a/satz1
    @key p4/abs3a/satz2
    @key p4/abs4
    @key p4/abs10 -/
def stellung (f : Flaeche) : Stellung :=
  match f.bett with
  | .nein => .keines
  | .offen => .offen
  | .ja =>
    -- Fläche gemäß Abs 1 (mit Abs 4): Wassergut, vermutet, offen oder keines.
    let nachAbs1 : Stellung :=
      if f.buch = .bundEingetragen || (f.bundErwirbt && f.dienlich == .ja) then .wassergut
      else if f.buch ≠ .anders && !f.gegenbeweis then .vermutetWassergut
      else if f.bundErwirbt && f.dienlich == .offen then .offen
      else .keines
    match f.verwaltung with
    | .allgemein => nachAbs1
    | .bundesforste =>
        match nachAbs1 with
        | .wassergut => .bundesforsteGleichgehalten
        | .vermutetWassergut => .bundesforsteGleichgehalten
        | s => s
    | .bahnStrasseBundesbetrieb =>
        match f.dienlich with
        | .ja => .ausgenommenMitAbs10
        | .nein => .keines
        | .offen => .offen

/-- § 4 Abs 6 WRG: Kann Eigentum oder ein anderes dingliches Recht durch Ersitzung erworben (worden) sein? -/
inductive Ersitzung where
  /-- Die Ersitzungszeit war vor dem 1. November 1934 abgelaufen: § 4 Abs 6 steht dem Erwerb nicht entgegen (OGH RS0049646). Die übrigen Voraussetzungen der Ersitzung sind nicht geprüft. -/
  | nichtAusgeschlossen
  /-- Durch Ersitzung nicht erworben (Abs 6). -/
  | ausgeschlossen
  /-- § 4 Abs 6 trifft die Fläche nicht; andere Regeln sind nicht geprüft. -/
  | nichtErfasst
  /-- Nach den Angaben offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 4 Abs 6 (mit Abs 3a Satz 2 und Abs 10): Ersitzung. `ablauf` ist der Tag, an dem die Ersitzungszeit abgelaufen wäre.
    @key p4/abs6 -/
def ersitzung (s : Stellung) (ablauf : Datum) : Ersitzung :=
  match s with
  | .keines => .nichtErfasst
  | .offen => .offen
  | _ =>
      if Datum.lt ablauf ⟨1934, 11, 1⟩ then .nichtAusgeschlossen
      else if ablauf = ⟨1934, 11, 1⟩ then .offen
      else .ausgeschlossen

/-- Der Rechtsakt, den § 4 Abs 8 an einen Bescheid bindet. -/
inductive Rechtsakt where
  /-- Übertragung des Eigentums (erster Strich). -/
  | eigentumsuebertragung
  /-- Einräumung eines anderen dinglichen Rechtes (zweiter Strich). -/
  | dinglichesRecht
  /-- Einräumung eines Notwegs (OGH RS0134373: nicht unter dem zweiten Strich). -/
  | notweg
  deriving DecidableEq, Repr

/-- Ergebnis nach § 4 Abs 8. -/
inductive Akt where
  /-- § 4 Abs 8 steht nicht entgegen; die Vorschriften über Bundesvermögen bleiben. -/
  | nachAbs8NichtAusgeschlossen
  /-- Nichtig: Der verlangte Bescheid fehlt. -/
  | nichtig
  /-- § 4 Abs 8 erfasst die Fläche oder den Akt nicht. -/
  | nichtErfasst
  /-- Nach den Angaben offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 4 Abs 8 (mit Abs 3a Satz 2 und Abs 10) WRG: Eigentumsübertragung erst nach dem Bescheid über die dauernde Entbehrlichkeit, ein anderes dingliches Recht
    erst nach dem Bescheid, dass die Widmungszwecke nicht beeinträchtigt werden; sonst nichtig. `bescheid` sagt, ob der jeweils passende Bescheid vorliegt.
    @key p4/abs8/satz1
    @key p4/abs8/strich1
    @key p4/abs8/strich2
    @key p4/abs8/s1 -/
def rechtsakt (s : Stellung) (a : Rechtsakt) (bescheid : Bool) : Akt :=
  match a with
  | .notweg => .nichtErfasst
  | _ =>
    match s with
    | .keines => .nichtErfasst
    | .offen => .offen
    | _ => if bescheid then .nachAbs8NichtAusgeschlossen else .nichtig

/-- § 4 Abs 9 Satz 2 WRG: Partei eines Feststellungsbescheids nach Abs 8 sind der Bund und wer einen Rechtstitel für den Erwerb der beanspruchten Liegenschaft besitzt.
    @key p4/abs9/satz2 -/
def istPartei (istBund hatRechtstitel : Bool) : Bool := istBund || hatRechtstitel

/-- Wem eine Insel zukommt, die im Gewässerbett entsteht. -/
inductive Insel where
  /-- Dem Bund vorbehalten (§ 4 Abs 5 WRG). -/
  | bundVorbehalten
  /-- Nach §§ 407, 408 ABGB. -/
  | abgb (z : Zuordnung407)
  /-- Offen, ob das Bett zum öffentlichen Wassergut gehört. -/
  | offen
  deriving DecidableEq, Repr

/-- § 4 Abs 5 WRG: Entsteht die Insel neu in einem Gewässerbett, das zum öffentlichen Wassergut gehört, ist ihr Eigentum dem Bund vorbehalten, auch auf einem nicht
    schiffbaren Fluss; sonst gelten §§ 407, 408 ABGB. Entsteht sie durch Teilung in Arme, Austrocknung oder Überschwemmung, bleiben die Rechte des vorigen Eigentümers (§ 408 ABGB).
    @key p4/abs5 -/
def insel (betWassergut : Wertung) (e : Entstehung) (l : Lage) (schiffbar : Bool) : Insel :=
  if bleibtEigentum408 e then .abgb (insel407 e l schiffbar)
  else match betWassergut with
  | .ja => .bundVorbehalten
  | .nein => .abgb (insel407 e l schiffbar)
  | .offen => .offen

/-- § 5 Abs 1 Satz 2 WRG: Die Benutzung nur des Bettes über den Gemeingebrauch hinaus braucht jedenfalls die Einwilligung des Grundeigentümers. -/
inductive Einwilligung where
  /-- Die Einwilligung des Grundeigentümers ist jedenfalls erforderlich. -/
  | erforderlich
  /-- Satz 2 verlangt sie nicht; der Satz regelt den Fall nicht. -/
  | nichtNachSatz2
  deriving DecidableEq, Repr

/-- § 5 Abs 1 Satz 2 WRG.
    @key p5/abs1/satz2 -/
def einwilligung (nurBett ueberGemeingebrauch : Bool) : Einwilligung :=
  if nurBett && ueberGemeingebrauch then .erforderlich else .nichtNachSatz2

/-- § 6 Abs 2 WRG: Überfuhranlagen brauchen, neben anderen Genehmigungen, die wasserrechtliche Bewilligung, soweit es Anlagen der in § 38 bezeichneten Art sind. -/
inductive Ueberfuhr where
  /-- Wasserrechtliche Bewilligung erforderlich. -/
  | bewilligungNoetig
  /-- Keine Bewilligungspflicht aus § 6 Abs 2; andere Bestimmungen sind nicht geprüft. -/
  | nichtNachAbs2
  /-- Offen, ob es eine Anlage der in § 38 bezeichneten Art ist. -/
  | offen
  deriving DecidableEq, Repr

/-- § 6 Abs 2 WRG.
    @key p6/abs2 -/
def ueberfuhr (anlageNachPar38 : Wertung) : Ueberfuhr :=
  match anlageNachPar38 with
  | .ja => .bewilligungNoetig
  | .nein => .nichtNachAbs2
  | .offen => .offen

/-- Der Bund als eingetragener Eigentümer macht ein Bett zu Wassergut; ohne Bett kein Wassergut. -/
theorem eingetragener_bund_wassergut :
    stellung ⟨.ja, .allgemein, .bundEingetragen, false, .nein, false⟩ = .wassergut ∧
    stellung ⟨.nein, .allgemein, .bundEingetragen, false, .ja, true⟩ = .keines ∧
    stellung ⟨.offen, .allgemein, .bundEingetragen, false, .ja, true⟩ = .offen := by
  decide

/-- Nicht aufgenommen oder ohne eingetragenen Eigentümer: vermutet, bis der Gegenbeweis gelingt; anders eingetragen: kein Wassergut. -/
theorem nicht_aufgenommen_vermutet :
    stellung ⟨.ja, .allgemein, .nichtAufgenommenOeffentlichesGut, false, .nein, false⟩ = .vermutetWassergut ∧
    stellung ⟨.ja, .allgemein, .ersichtlichOhneEigentuemer, false, .nein, false⟩ = .vermutetWassergut ∧
    stellung ⟨.ja, .allgemein, .nichtAufgenommenOeffentlichesGut, true, .nein, false⟩ = .keines ∧
    stellung ⟨.ja, .allgemein, .ersichtlichOhneEigentuemer, true, .nein, false⟩ = .keines ∧
    stellung ⟨.ja, .allgemein, .anders, false, .nein, false⟩ = .keines := by
  decide

/-- Abs 4: Mit dem Erwerb durch den Bund wird eine dienliche Fläche Wassergut, auch wenn das Buch noch nichts ausweist; ist offen, ob sie dienlich ist, bleibt es offen. -/
theorem erwerb_macht_wassergut :
    stellung ⟨.ja, .allgemein, .anders, false, .ja, true⟩ = .wassergut ∧
    stellung ⟨.ja, .allgemein, .anders, false, .nein, true⟩ = .keines ∧
    stellung ⟨.ja, .allgemein, .anders, false, .offen, true⟩ = .offen ∧
    stellung ⟨.ja, .allgemein, .anders, false, .offen, false⟩ = .keines := by
  decide

/-- Die Ausnahmen der Abs 3 und 3a haben verschiedene Folgen: Bahn und Straße nur Abs 10 (wenn dienlich), Bundesforste die Gleichstellung. -/
theorem ausnahmen_verschiedene_folgen :
    stellung ⟨.ja, .bahnStrasseBundesbetrieb, .bundEingetragen, false, .ja, true⟩ = .ausgenommenMitAbs10 ∧
    stellung ⟨.ja, .bahnStrasseBundesbetrieb, .bundEingetragen, false, .nein, true⟩ = .keines ∧
    stellung ⟨.ja, .bahnStrasseBundesbetrieb, .bundEingetragen, false, .offen, true⟩ = .offen ∧
    stellung ⟨.ja, .bundesforste, .bundEingetragen, false, .ja, true⟩ = .bundesforsteGleichgehalten ∧
    stellung ⟨.ja, .bundesforste, .nichtAufgenommenOeffentlichesGut, false, .nein, false⟩ = .bundesforsteGleichgehalten ∧
    stellung ⟨.ja, .bundesforste, .anders, false, .nein, false⟩ = .keines ∧
    stellung ⟨.ja, .bundesforste, .nichtAufgenommenOeffentlichesGut, true, .nein, false⟩ = .keines ∧
    stellung ⟨.ja, .bundesforste, .anders, false, .offen, true⟩ = .offen ∧
    stellung ⟨.ja, .allgemein, .nichtAufgenommenOeffentlichesGut, true, .offen, true⟩ = .offen ∧
    stellung ⟨.ja, .allgemein, .nichtAufgenommenOeffentlichesGut, true, .ja, true⟩ = .wassergut := by
  decide

/-- Ersitzung: vor dem 1. November 1934 abgelaufen nicht ausgeschlossen, der Tag selbst offen, einen Tag später ausgeschlossen; auch bei Gleichgehaltenen. -/
theorem ersitzung_grenze_1934 :
    ersitzung .wassergut ⟨1934, 10, 31⟩ = .nichtAusgeschlossen ∧ ersitzung .wassergut ⟨1934, 11, 1⟩ = .offen ∧ ersitzung .wassergut ⟨1934, 11, 2⟩ = .ausgeschlossen ∧
    ersitzung .bundesforsteGleichgehalten ⟨2000, 1, 1⟩ = .ausgeschlossen ∧ ersitzung .ausgenommenMitAbs10 ⟨2000, 1, 1⟩ = .ausgeschlossen ∧
    ersitzung .vermutetWassergut ⟨2000, 1, 1⟩ = .ausgeschlossen ∧ ersitzung .keines ⟨2000, 1, 1⟩ = .nichtErfasst ∧
    ersitzung .offen ⟨2000, 1, 1⟩ = .offen := by
  decide

/-- Ohne den Bescheid ist die Übertragung des Eigentums und die Einräumung eines dinglichen Rechtes nichtig; der Notweg fällt nicht darunter. -/
theorem veraeusserung_ohne_bescheid_nichtig :
    rechtsakt .wassergut .eigentumsuebertragung false = .nichtig ∧ rechtsakt .wassergut .dinglichesRecht false = .nichtig ∧
    rechtsakt .wassergut .eigentumsuebertragung true = .nachAbs8NichtAusgeschlossen ∧
    rechtsakt .ausgenommenMitAbs10 .dinglichesRecht false = .nichtig ∧ rechtsakt .bundesforsteGleichgehalten .dinglichesRecht false = .nichtig ∧
    rechtsakt .wassergut .notweg false = .nichtErfasst ∧ rechtsakt .keines .eigentumsuebertragung false = .nichtErfasst ∧
    rechtsakt .offen .dinglichesRecht true = .offen := by
  decide

/-- Parteien sind der Bund und der Inhaber eines Rechtstitels, sonst niemand. -/
theorem wrg_partei_beispiele : istPartei true false = true ∧ istPartei false true = true ∧ istPartei false false = false := by decide

/-- Im Bett des Wassergutes ist die Insel dem Bund vorbehalten, obwohl § 407 ABGB sie auf einem nicht schiffbaren Gewässer den Ufern gäbe. -/
theorem insel_im_wassergut_bundesvorbehalt :
    insel .ja .neubildung .mitte false = .bundVorbehalten ∧ insel .nein .neubildung .mitte false = .abgb .beideUfer ∧
    insel .nein .neubildung .mitte true = .abgb .staatVorbehalten ∧ insel .offen .neubildung .mitte false = .offen := by
  decide

/-- Im Wassergut bleibt bei Teilung in Arme, Austrocknung und Überschwemmung das vorige Eigentum; vorbehalten ist nur die neu entstandene Insel. -/
theorem insel_nur_bei_neubildung_vorbehalten :
    insel .ja .teilungInArme .mitte false = .abgb .bisherigerEigentuemer ∧ insel .ja .ueberschwemmung .mitte false = .abgb .bisherigerEigentuemer ∧
    insel .ja .austrocknung .mitte true = .abgb .bisherigerEigentuemer ∧ insel .offen .teilungInArme .mitte false = .abgb .bisherigerEigentuemer := by
  decide

/-- Einwilligung nur, wenn beides zutrifft. -/
theorem wrg_einwilligung_beispiele :
    einwilligung true true = .erforderlich ∧ einwilligung true false = .nichtNachSatz2 ∧ einwilligung false true = .nichtNachSatz2 := by
  decide

/-- Die drei Ausgänge für Überfuhranlagen. -/
theorem ueberfuhr_beispiele : ueberfuhr .ja = .bewilligungNoetig ∧ ueberfuhr .nein = .nichtNachAbs2 ∧ ueberfuhr .offen = .offen := by decide

end AustrianLawLean.WRG.Wassergut4
