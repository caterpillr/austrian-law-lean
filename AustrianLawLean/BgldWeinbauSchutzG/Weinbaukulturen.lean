import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Burgenland: Schutz der Weinbaukulturen vor Staren (Burgenländisches Weinbaukulturenschutzgesetz 2024)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Burgenland, Burgenländisches Weinbaukulturenschutzgesetz 2024 (Gesetzesnummer `20001468`), in Kraft seit
4. Juli 2024 (§ 18 Abs 1): § 3 (`LBG40026713`), § 4 (`LBG40026714`), § 5 (`LBG40026715`), § 7 (`LBG40026717`), § 8 (`LBG40026718`),
§ 9 (`LBG40026719`), § 10 (`LBG40026720`), § 11 (`LBG40026721`), § 13 (`LBG40026723`), § 15 (`LBG40026725`), § 16 (`LBG40026726`),
§ 18 (`LBG40026728`). Eine frühere Fassung dieses Gesetzes gibt es nicht.

Zitate (wörtlich):
* **§ 3 Abs 1 Z 2:** „a) weder halbautomatische oder automatische Gewehre noch scharfe Munition verwendet werden oder b)
  Schreckschusspistolen oder Knallkörper zum Einsatz kommen und c) die Maßnahmen zeitlich von der Morgendämmerung bis zur
  Abenddämmerung begrenzt sind.“
* **§ 3 Abs 1 Z 3:** „a) Schreckschusspistolen und Knallkörper verwendet werden und b) die Maßnahmen zeitlich von der Morgendämmerung
  bis zur Abenddämmerung begrenzt sind.“
* **§ 4:** „Gemeinsame Maßnahmen im Sinne des § 3 können frühestens ab dem 10. Juli, jedoch längstens bis 15. November eines jeden Jahres
  durchgeführt werden.“
* **§ 8 Abs 2 letzter Satz:** „Für Weingartenflächen, deren Reben weniger als drei Jahre alt sind, ist kein Kostenbeitrag zu leisten.“
* **§ 10 Abs 2:** „Der Abschuss mit anderen Waffen als Jagdwaffen, insbesondere Sprengstoffen und halbautomatischen oder automatischen
  Waffen, deren Magazin mehr als zwei Patronen aufnehmen kann, ist nicht zulässig.“
* **§ 10 Abs 4 Satz 1:** „Insgesamt dürfen in den in § 9 genannten Gemeinden pro Jahr 500 Stare abgeschossen werden.“
* **§ 11 Abs 1:** „Der Abschuss von Staren während der Brut- und Aufzuchtzeit ist verboten. Maßnahmen im Sinne des § 9 können von der
  Gemeinde frühestens ab dem 15. Juli, längstens bis 15. November durchgeführt werden.“
* **§ 13 Abs 1:** „Die beauftragten Personen haben der Gemeinde nach Ende des angeordneten Abschusszeitraumes die Abschusszahlen
  innerhalb von zwei Wochen zu melden.“
* **§ 15 Abs 1:** „Als geeignet gelten Netze mit einer Maschenweite von maximal 25 x 25 mm. Bei gleichseitigen Dreiecken oder Vielecken
  sind Netze mit einer Maschenweite von maximal 625 mm² zu verwenden.“ … „dürfen bis zum 1. März 2026 verwendet werden.“
* **§ 15 Abs 2 Satz 2:** „Die Weinbautreibenden, die mit Netzen ihre Weinbaukulturen schützen, haben mindestens alle drei Tage die
  eingenetzten Weingartenflächen zu begehen und zu kontrollieren.“
* **§ 16 Abs 1:** „… ist mit einer Geldstrafe von 360 Euro bis zu 3 600 Euro, im Falle ihrer Uneinbringlichkeit mit Freiheitsstrafe von
  vier Tagen bis sechs Wochen, zu bestrafen.“
* **§ 16 Abs 2:** „… ist mit einer Geldstrafe von bis 1 100 Euro, im Falle ihrer Uneinbringlichkeit mit Freiheitsstrafe bis zu zwei
  Wochen, zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

`vertreibungErlaubt`, `abschussErlaubt`, `meldungRechtzeitig`, `netzGeeignet` und `beitrag` geben für frühere Tage als den 4. Juli 2024 `none` (`inkrafttreten`). Was davor galt (§ 5 Bgld. PSG 2019 und § 83
Bgld. JagdG 2017, § 18 Abs 2), ist nicht modelliert.

## Rechtsprechung

Abgefragt im RIS (Titel ‚Burgenländisches Weinbaukulturenschutzgesetz‘ bei Vwgh, Lvwg und Vfgh, 31. 12. 2026): keine Entscheidung mit
diesem Gesetz als Fundstelle. Die Lesarten unten sind Lesarten des Modells.

## Lesarten

* **Jäger (§ 3 Abs 1 Z 2):** Die Aufzählung „a) … oder b) … und c)“ lässt zwei Lesungen zu: (a oder b) und c, oder a oder (b und c).
  Nach der zweiten dürfte außerhalb der Dämmerungszeiten schießen, wer weder halbautomatische Gewehre noch scharfe Munition verwendet.
  Wo beide Lesungen verschieden ausgehen, gibt `vertreibungErlaubt` `offen`.
* **Weingartenhüter (§ 3 Abs 1 Z 3):** „Schreckschusspistolen und Knallkörper“ kann die zugelassenen Mittel nennen oder beide verlangen.
  Wer nur eines davon verwendet, bekommt `offen`. § 2 Abs 5 beschreibt die Hüter als solche, die mit Schreckschusspistolen oder Knallkörpern
  arbeiten; das spricht für die erste Lesart, entscheidet § 3 Abs 1 Z 3 lit a aber nicht.
* **Nationalpark (§ 3 Abs 1 Z 1 lit b):** „tunlichst“ ist eine Wertung.
* **Deutschkreutz:** Z 4 schreibt „Deutschkreuz“; das Modell liest darin dieselbe Gemeinde wie in Z 1 bis 3.
* **Netzkontrolle (§ 15 Abs 2):** „mindestens alle drei Tage“ heißt: Zwischen zwei Kontrollen liegen höchstens drei Tage.
* **Reben unter drei Jahren (§ 8 Abs 2):** Maßgeblich ist der Beginn der Vertreibung (Lesart). Am dritten Jahrestag des Auspflanzens sind
  die Reben nicht mehr „weniger als drei Jahre alt“.
* **Anzeige bis 1. August (§ 8 Abs 2):** Fällt der Tag auf ein Wochenende, ist offen, wo AVG und Art 5 EuFrÜb verschieden ausgehen.
* **Meldung der Abschusszahlen (§ 13 Abs 1):** 14 Tage nach dem Ende des angeordneten Abschusszeitraums; ob der letzte Tag bei einem
  Wochenende rückt, ist offen.

## Befunde

* **Die Kontingentverletzung ist in § 16 nicht genannt (`kontingent_nicht_in_16`):** § 16 Abs 1 nennt aus § 10 nur die Absätze 1 bis 3,
  nicht Abs 4 (500 Stare je Jahr). Ebenso fehlen die Zeiträume der §§ 4 und 11 Abs 1. Ob andere Gesetze (etwa das Jagdgesetz) strafen,
  prüft das Modell nicht.
* **Wortlautfrage bei den Jägern (`jaeger_ausserhalb_der_daemmerung_offen`):** siehe Lesarten.
* **Alte Netze sind seit 2. März 2026 an die Maschenweite gebunden (`alte_netze_ende_2026`).**

## Nicht modelliert

* § 1 (Ziel), § 2 (Begriffe, Verweise auf das Weinbaugesetz und das Jagdgesetz), § 6 (Kostenvermeidung, Aufzeichnungen ohne Frist),
  § 12, § 14 (Netze müssen geeignet sein, geregelt in § 15), § 17.
* § 3 Abs 2 bis 4: befristete Genehmigung anderer Maßnahmen, Stellungnahme und Zustellfiktion für Umweltorganisationen, Beschwerderecht.
* § 5 Abs 2 ist als Eingaben (Reife, keine andere Lösung) geführt; Abs 1 (Pflicht der Gemeinde) nicht.
* § 7 (Anzeige, Abgabe und Vorlage der Aufzeichnungen): Fristen ohne eigene Rechnung, nur der Tatbestand in § 16 Abs 2.
* § 8 Abs 1: Vorschreibung der Kosten nach dem Weinbaukataster; die Höhe der Ermäßigung legt die Gemeinde fest, der Anteil nach Fläche
  enthält keine Rundungsregel.
* § 11 Abs 2: wer abschießen darf (Jagdausübungsberechtigte, Jagdschutz- und Feldschutzorgane), als Eingabe `berechtigt`.
* § 13 Abs 2 und 3: Zusammenfassung der Gemeinde, Verordnung der Landesregierung; eine herabgesetzte Höchstzahl ist Eingabe.
* § 15 Abs 1 Satz 3: Farbe der Netze als Eingabe; Satz 2 des Abs 2 ist nur für die drei Tage gerechnet.

@nicht-modelliert 20001468/p3@LBG40026713/abs2: befristete Genehmigung anderer Maßnahmen mit Stellungnahmefrist (Ermessen der Landesregierung)
@nicht-modelliert 20001468/p3@LBG40026713/abs3: Bereitstellung des Bescheids und Zustellfiktion für Umweltorganisationen
@nicht-modelliert 20001468/p3@LBG40026713/abs4: Beschwerderecht der Umweltanwaltschaft und der Umweltorganisationen
@nicht-modelliert 20001468/p5@LBG40026715/abs1: Pflicht der Gemeinde zur Durchführung, Einbindung Dritter
@nicht-modelliert 20001468/p7@LBG40026717: Anzeige, wöchentliche Abgabe und Vorlage der Aufzeichnungen bis 31. Dezember
@nicht-modelliert 20001468/p8@LBG40026718/abs1: Vorschreibung der Kosten nach dem Weinbaukataster
@nicht-modelliert 20001468/p9@LBG40026719/abs1/satz1: Zulässigkeit der Abschüsse zur Vergrämung, in `abschussErlaubt` mit § 10 und § 11
@nicht-modelliert 20001468/p11@LBG40026721/abs2: Kreis der Abschussberechtigten als Eingabe `berechtigt`
@nicht-modelliert 20001468/p13@LBG40026723/abs2: Zusammenfassung der Gemeinde an die Landesregierung bis 31. Dezember
@nicht-modelliert 20001468/p13@LBG40026723/abs3: Verordnung bei Gefährdung des Bestands, Höchstzahl als Eingabe
@nicht-modelliert 20001468/p18@LBG40026728/abs2: Außerkrafttreten älterer Bestimmungen
@nicht-modelliert 20001468/p18@LBG40026728/abs1: Inkrafttreten am Tag nach der Kundmachung, in Geltungsbeginn und `inkrafttreten`
-/

-- Modultabelle: §§ 3, 4, 5, 8 bis 11, 13, 15, 16 Bgld. Weinbaukulturenschutzgesetz 2024 (Vertreibung, Abschuss von Staren, Netze, Strafen) | `kontingent_nicht_in_16`, `jaeger_ausserhalb_der_daemmerung_offen`, `alte_netze_ende_2026`

namespace AustrianLawLean.BgldWeinbauSchutzG.Weinbaukulturen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung (ja nein offen und oder nicht ofBool)

/-- Tag des Inkrafttretens (§ 18 Abs 1, laut RIS 4. Juli 2024). -/
def inkrafttreten : Datum := ⟨2024, 7, 4⟩

/-- Die vier Arten gemeinsamer Vertreibungsmaßnahmen des § 3 Abs 1. -/
inductive Methode where
  /-- Z 1: Kleinflugzeuge und unbemannte Luftfahrzeuge. -/
  | luftfahrzeug
  /-- Z 2: Schüsse durch Jägerinnen und Jäger. -/
  | jaeger
  /-- Z 3: Schüsse durch Weingartenhüterinnen und Weingartenhüter. -/
  | weingartenhueter
  /-- Z 4: Greifvögel unter Aufsicht einer zur Beizjagd ausgebildeten Person. -/
  | greifvogel
deriving DecidableEq

/-- § 3 Abs 1 Z 1: Gemeinden der Vertreibung aus der Luft. -/
def gemeindenLuft : List String :=
  ["Deutschkreutz", "Gols", "Mönchhof", "Neusiedl am See", "Pamhagen", "Rust", "Weiden am See"]

/-- § 3 Abs 1 Z 2: Gemeinden der Vertreibung durch Jäger. -/
def gemeindenJaeger : List String :=
  ["Andau", "Antau", "Apetlon", "Breitenbrunn am Neusiedler See", "Bruckneudorf-Kaisersteinbruch", "Deutschkreutz", "Donnerskirchen",
   "Edelstal", "Eberau", "Eisenstadt", "Eltendorf", "Frauenkirchen", "Gerersdorf-Sulz", "Gols", "Großhöflein", "Großwarasdorf",
   "Güssing", "Halbturn", "Horitschon", "Illmitz", "Jois", "Kittsee", "Kohfidisch", "Mönchhof", "Mörbisch am See", "Neckenmarkt",
   "Neusiedl am See", "Oggau am Neusiedler See", "Oslip", "Pama", "Pamhagen", "Podersdorf am See", "Pöttelsdorf",
   "Purbach am Neusiedler See", "Raiding", "Ritzing", "Rust", "Sankt Andrä am Zicksee", "Sankt Margarethen im Burgenland",
   "Schützen am Gebirge", "Siegendorf", "Sigleß", "Strem", "Tadten", "Tobaj", "Trausdorf an der Wulka", "Wallern im Burgenland",
   "Weiden am See", "Winden am See", "Zemendorf-Stöttera"]

/-- § 3 Abs 1 Z 3: Gemeinden der Vertreibung durch Weingartenhüter. Anders als Z 2 mit Jennersdorf und Wulkaprodersdorf, ohne Eisenstadt und Tobaj. -/
def gemeindenHueter : List String :=
  ["Andau", "Antau", "Apetlon", "Breitenbrunn am Neusiedler See", "Bruckneudorf-Kaisersteinbruch", "Deutschkreutz", "Donnerskirchen",
   "Eberau", "Edelstal", "Eltendorf", "Frauenkirchen", "Gerersdorf-Sulz", "Gols", "Großhöflein", "Großwarasdorf", "Güssing",
   "Halbturn", "Horitschon", "Illmitz", "Jennersdorf", "Jois", "Kittsee", "Kohfidisch", "Mönchhof", "Mörbisch am See", "Neckenmarkt",
   "Neusiedl am See", "Oggau am Neusiedler See", "Oslip", "Pama", "Pamhagen", "Podersdorf am See", "Pöttelsdorf",
   "Purbach am Neusiedler See", "Raiding", "Ritzing", "Rust", "Sankt Andrä am Zicksee", "Sankt Margarethen im Burgenland",
   "Schützen am Gebirge", "Siegendorf", "Sigleß", "Strem", "Tadten", "Trausdorf an der Wulka", "Wallern im Burgenland",
   "Weiden am See", "Winden am See", "Wulkaprodersdorf", "Zemendorf-Stöttera"]

/-- § 3 Abs 1 Z 4: Gemeinden der Vertreibung mit Greifvögeln. -/
def gemeindenGreifvogel : List String := ["Deutschkreutz", "Kohfidisch", "Mönchhof", "Rust", "Schützen am Gebirge"]

/-- Die Gemeindeliste einer Maßnahme (§ 3 Abs 1). -/
def gemeinden : Methode → List String
  | .luftfahrzeug => gemeindenLuft
  | .jaeger => gemeindenJaeger
  | .weingartenhueter => gemeindenHueter
  | .greifvogel => gemeindenGreifvogel

/-- Tatsachen zu einer Vertreibungsmaßnahme. Alle Felder sind Pflichtangaben. -/
structure Vertreibung where
  /-- Art der Maßnahme. -/
  methode : Methode
  /-- Gemeinde, in deren Gebiet die Weingartenflächen liegen. -/
  gemeinde : String
  /-- Nur von der Morgen- bis zur Abenddämmerung. -/
  beiTageslicht : Bool
  /-- Z 1: Kleinflugzeug oder unbemanntes Luftfahrzeug der Klasse 1 (§ 24f Luftfahrtgesetz). -/
  kleinflugzeugOderKlasse1 : Bool
  /-- Z 1 lit b: Störung anderer Vogelarten im Nationalpark wird tunlichst vermieden. -/
  nationalparkGeschont : Wertung
  /-- Z 2 lit a: weder halbautomatische oder automatische Gewehre noch scharfe Munition. -/
  ohneAutomatikUndScharfe : Bool
  /-- Schreckschusspistolen werden eingesetzt. -/
  schreckschuss : Bool
  /-- Knallkörper werden eingesetzt. -/
  knallkoerper : Bool
  /-- Z 4: Aufsicht einer zur Beizjagd ausgebildeten Person. -/
  beizaufsicht : Bool
  /-- § 5 Abs 2 Z 1: Die Trauben haben einen für den Star nutzbaren Reifegrad. -/
  reif : Wertung
  /-- § 5 Abs 2 Z 2: keine andere zufriedenstellende Lösung. -/
  keineAndereLoesung : Wertung

/-- § 3 Abs 1 Z 2 lit a bis c: Lesart ‚(a oder b) und c‘ gegen ‚a oder (b und c)‘; `offen`, wo sie verschieden ausgehen. -/
def jaegerBedingung (ohneAutomatik schreckOderKnall tageslicht : Bool) : Wertung :=
  if (ohneAutomatik || schreckOderKnall) && tageslicht then ja
  else if ohneAutomatik then offen
  else nein

/-- Die Bedingungen der Buchstaben je Methode (§ 3 Abs 1). -/
def methodenBedingung (v : Vertreibung) : Wertung :=
  match v.methode with
  | .luftfahrzeug => und (ofBool (v.kleinflugzeugOderKlasse1 && v.beiTageslicht)) v.nationalparkGeschont
  | .jaeger => jaegerBedingung v.ohneAutomatikUndScharfe (v.schreckschuss || v.knallkoerper) v.beiTageslicht
  | .weingartenhueter =>
    if !v.beiTageslicht then nein
    else if v.schreckschuss && v.knallkoerper then ja
    else if v.schreckschuss || v.knallkoerper then offen
    else nein
  | .greifvogel => ofBool v.beizaufsicht

/-- § 4: Liegt der Tag zwischen dem 10. Juli und dem 15. November (beide eingeschlossen)? @key 20001468/p4@LBG40026714 -/
def imVertreibungsZeitraum (t : Datum) : Bool :=
  Datum.le ⟨t.jahr, 7, 10⟩ t && Datum.le t ⟨t.jahr, 11, 15⟩

/-- §§ 3 bis 5: Steht das Gesetz der gemeinsamen Maßnahme am Tag `t` nicht entgegen? `ja`: die Gemeinde steht in der Liste der Methode, die
Bedingungen der Buchstaben, der Zeitraum und § 5 Abs 2 sind erfüllt; `none` vor dem 4. Juli 2024. Andere nach § 3 Abs 2 genehmigte
Maßnahmen sind nicht erfasst. Annahme: Die Gemeinde führt die Maßnahme durch oder lässt sie durchführen (§ 5 Abs 1). @key 20001468/p3@LBG40026713/abs1 @key 20001468/p5@LBG40026715/abs2 -/
def vertreibungErlaubt (v : Vertreibung) (t : Datum) : Option Wertung :=
  if Datum.lt t inkrafttreten then none
  else some (und (und (ofBool ((gemeinden v.methode).contains v.gemeinde && imVertreibungsZeitraum t)) (methodenBedingung v))
    (und v.reif v.keineAndereLoesung))

/-- § 9: Gemeinden, in denen Abschüsse zur Vergrämung möglich sind. -/
def gemeindenAbschuss : List String :=
  ["Andau", "Apetlon", "Bruckneudorf-Kaisersteinbruch", "Deutschkreutz", "Donnerskirchen", "Edelstal", "Eisenstadt", "Gols",
   "Großhöflein", "Halbturn", "Horitschon", "Illmitz", "Jois", "Mönchhof", "Mörbisch am See", "Neckenmarkt", "Neusiedl am See",
   "Oggau am Neusiedler See", "Oslip", "Pamhagen", "Podersdorf am See", "Pöttelsdorf", "Purbach am Neusiedler See", "Rust",
   "Schützen am Gebirge", "Sankt Andrä am Zicksee", "Sankt Margarethen im Burgenland", "Tadten", "Wallern im Burgenland",
   "Weiden am See", "Winden am See", "Zemendorf-Stöttera"]

/-- Die Waffe eines Abschusses (§ 10 Abs 2). -/
structure Waffe where
  /-- Ist sie eine Jagdwaffe? -/
  jagdwaffe : Bool
  /-- Halbautomatisch oder automatisch? -/
  selbstladend : Bool
  /-- Fassungsvermögen des Magazins in Patronen. -/
  magazin : Nat

/-- § 10 Abs 2: Zulässig ist nur eine Jagdwaffe, und eine halbautomatische oder automatische nur mit Magazin für höchstens zwei
Patronen (Lesart: der Relativsatz „deren Magazin …“ beschränkt die halbautomatischen und automatischen Waffen).
@key 20001468/p10@LBG40026720/abs2 -/
def waffeZulaessig (w : Waffe) : Bool :=
  w.jagdwaffe && !(w.selbstladend && decide (2 < w.magazin))

/-- Tatsachen zu einem Abschuss. Alle Felder sind Pflichtangaben. -/
structure Abschuss where
  /-- Gemeinde der Weingartenflächen. -/
  gemeinde : String
  /-- § 10 Abs 1: nur selektiv einzelne Stare, soweit zum Fernhalten des Schwarms erforderlich. -/
  selektivErforderlich : Wertung
  /-- Waffe des Abschusses. -/
  waffe : Waffe
  /-- § 10 Abs 3: von der Morgen- bis zur Abenddämmerung. -/
  beiTageslicht : Bool
  /-- § 10 Abs 4: im Jahr schon eingetragene Abschüsse. -/
  bisher : Nat
  /-- § 10 Abs 4 und § 13 Abs 3: Höchstzahl des Jahres (500, durch Verordnung herabsetzbar). -/
  hoechstzahl : Nat
  /-- § 11 Abs 2: gehört zum Kreis der Berechtigten, von der Gemeinde herangezogen. -/
  berechtigt : Bool
  /-- § 11 Abs 1 Satz 1: Brut- und Aufzuchtzeit der Stare. -/
  brutUndAufzuchtzeit : Wertung
  /-- § 11 Abs 3 Z 1: Reifegrad erreicht. -/
  reif : Wertung
  /-- § 9 und § 11 Abs 3 Z 2: andere Maßnahmen zeigen keine ausreichende Wirkung. -/
  andereWirkungslos : Wertung

/-- § 10 Abs 4 Satz 1: Ist das Jahreskontingent vor diesem Abschuss noch nicht erfüllt? Die Höchstzahl ist 500, oder niedriger, wenn die
Landesregierung sie nach § 13 Abs 3 herabgesetzt hat. @key 20001468/p10@LBG40026720/abs4 -/
def kontingentFrei (bisher hoechstzahl : Nat) : Bool := decide (bisher < min hoechstzahl 500)

/-- § 11 Abs 1: Abschusszeitraum vom 15. Juli bis 15. November (beide eingeschlossen). @key 20001468/p11@LBG40026721/abs1 -/
def imAbschussZeitraum (t : Datum) : Bool :=
  Datum.le ⟨t.jahr, 7, 15⟩ t && Datum.le t ⟨t.jahr, 11, 15⟩

/-- §§ 9 bis 11: Steht das Gesetz dem Abschuss eines Stars am Tag `t` nicht entgegen? `none` vor dem 4. Juli 2024. Das Verbot während der
Brut- und Aufzuchtzeit (§ 11 Abs 1 Satz 1) ist eine Eingabe, weil das Gesetz diese Zeit nicht nach Tagen bestimmt. @key 20001468/p10@LBG40026720/abs1 @key 20001468/p10@LBG40026720/abs3
@key 20001468/p11@LBG40026721/abs3 -/
def abschussErlaubt (a : Abschuss) (t : Datum) : Option Wertung :=
  if Datum.lt t inkrafttreten then none
  else some (und (und (ofBool (gemeindenAbschuss.contains a.gemeinde && waffeZulaessig a.waffe && a.beiTageslicht &&
      kontingentFrei a.bisher a.hoechstzahl && imAbschussZeitraum t && a.berechtigt)) a.selektivErforderlich)
    (und (nicht a.brutUndAufzuchtzeit) (und a.reif a.andereWirkungslos)))

/-- § 13 Abs 1: Wurden die Abschusszahlen innerhalb von zwei Wochen nach dem Ende des angeordneten Abschusszeitraums gemeldet?
`none` für Zeiträume, die vor dem Inkrafttreten enden. @key 20001468/p13@LBG40026723/abs1 -/
def meldungRechtzeitig (ende meldung : Datum) : Option Wertung :=
  if Datum.lt ende inkrafttreten then none
  else some (Fristende.rechtzeitigMitOderOhneVerschiebung (ende.plusTage 14) meldung)

/-- Form eines Netzes (§ 15 Abs 1): rechteckige Maschen mit Seiten in Millimetern, oder gleichseitige Dreiecke oder Vielecke mit
der Maschenfläche in Quadratmillimetern. -/
inductive Masche where
  /-- Maschen mit den Seitenlängen `a` und `b` in mm. -/
  | rechteck (a b : Nat)
  /-- Gleichseitiges Dreieck oder Vieleck mit der Fläche in mm². -/
  | vieleck (flaeche : Nat)

/-- § 15 Abs 1 Satz 1 und 2: höchstens 25 x 25 mm, bei gleichseitigen Dreiecken oder Vielecken höchstens 625 mm². -/
def maschePasst : Masche → Bool
  | .rechteck a b => decide (a ≤ 25) && decide (b ≤ 25)
  | .vieleck f => decide (f ≤ 625)

/-- § 15 Abs 1: Gilt das Netz am Tag `t` als geeignet? Netze, die aufgrund der Verordnung LGBl Nr. 72/2008 verwendet wurden (`altbestand`),
dürfen bis 1. März 2026 verwendet werden; sonst zählen Maschenweite und Farbe (transparent, dunkel oder naturnah). `none` vor dem
4. Juli 2024. Ob das Netz „in geeigneter Weise angebracht“ ist (§ 14), ist nicht modelliert; geprüft wird nur das Netz selbst.
@key 20001468/p15@LBG40026725/abs1 @key 20001468/p14@LBG40026724 -/
def netzGeeignet (altbestand : Bool) (m : Masche) (farbePasst : Bool) (t : Datum) : Option Bool :=
  if Datum.lt t inkrafttreten then none
  else some ((altbestand && Datum.le t ⟨2026, 3, 1⟩) || (maschePasst m && farbePasst))

/-- § 15 Abs 2 Satz 2: Liegen zwischen zwei Kontrollen höchstens drei Tage? @key 20001468/p15@LBG40026725/abs2 -/
def kontrolleInDreiTagen (letzte naechste : Datum) : Bool :=
  Datum.le letzte naechste && Datum.le naechste (letzte.plusTage 3)

/-- Beitrag zu den Vertreibungskosten (§ 8 Abs 2). -/
inductive Beitrag where
  /-- Kein Beitrag: Reben jünger als drei Jahre. -/
  | keiner
  /-- Ermäßigter Beitrag (Höhe legt die Gemeinde fest). -/
  | ermaessigt
  /-- Voller Beitrag. -/
  | voll
  /-- Offen, ob die Anzeige noch rechtzeitig war. -/
  | offenObAngezeigt
deriving DecidableEq

/-- § 8 Abs 2: Beitrag für eine Weingartenfläche. `beginn` ist der Beginn der Vertreibung, `netzGeeignet` das Netz zu diesem Zeitpunkt,
`anzeige` der Tag der Anzeige bei der Gemeinde (`none` = keine). `none`, wenn der Beginn vor dem Inkrafttreten liegt.
@key 20001468/p8@LBG40026718/abs2 -/
def beitrag (auspflanzung beginn : Datum) (netz : Bool) (anzeige : Option Datum) : Option Beitrag :=
  if Datum.lt beginn inkrafttreten then none
  else if Datum.lt beginn (auspflanzung.plusJahre 3) then some .keiner
  else if !netz then some .voll
  else match anzeige with
    | none => some .voll
    | some a => some (match Fristende.rechtzeitigAvgOderArt5 ⟨beginn.jahr, 8, 1⟩ a with
      | ja => .ermaessigt
      | offen => .offenObAngezeigt
      | nein => .voll)

/-- Verstöße gegen dieses Gesetz, geordnet nach ihrer Behandlung in § 16. -/
inductive Verstoss where
  /-- § 3 Abs 1 Z 1 bis 4: Bedingungen der Vertreibungsmaßnahmen. -/
  | vertreibung
  /-- § 10 Abs 1 bis 3: selektiver Abschuss, Waffe, Tageszeit. -/
  | abschussRegel
  /-- § 15 Abs 1: Eignung der Netze. -/
  | netz
  /-- § 6 Abs 2, § 7 Abs 2, § 12 oder § 13 Abs 1: Aufzeichnungen nicht oder nicht rechtzeitig übermittelt. -/
  | aufzeichnung
  /-- § 10 Abs 4: Jahreskontingent. -/
  | kontingent
  /-- § 4 oder § 11 Abs 1: Zeitraum. -/
  | zeitraum

/-- § 16: Geldstrafrahmen in Euro (Mindest-, Höchstbetrag). `none`, wenn § 16 den Verstoß nicht nennt (keine Aussage zu anderen
Gesetzen). @key 20001468/p16@LBG40026726/abs1 @key 20001468/p16@LBG40026726/abs2 -/
def strafrahmenEuro : Verstoss → Option (Nat × Nat)
  | .vertreibung => some (360, 3600)
  | .abschussRegel => some (360, 3600)
  | .netz => some (360, 3600)
  | .aufzeichnung => some (0, 1100)
  | .kontingent => none
  | .zeitraum => none

/-! ## Beispiele -/

/-- Jagd in Rust, mit Schreckschusspistole und Knallkörper bei Tageslicht, Voraussetzungen des § 5 erfüllt. -/
def musterVertreibung : Vertreibung :=
  { methode := .jaeger, gemeinde := "Rust", beiTageslicht := true, kleinflugzeugOderKlasse1 := true, nationalparkGeschont := ja, ohneAutomatikUndScharfe := true,
    schreckschuss := true, knallkoerper := true, beizaufsicht := false, reif := ja, keineAndereLoesung := ja }

/-- Abschuss in Rust mit Jagdwaffe, ohne Kontingentverbrauch. -/
def musterAbschuss : Abschuss :=
  { gemeinde := "Rust", selektivErforderlich := ja, waffe := ⟨true, false, 5⟩, beiTageslicht := true, bisher := 0, hoechstzahl := 500,
    berechtigt := true, brutUndAufzuchtzeit := nein, reif := ja, andereWirkungslos := ja }

example : vertreibungErlaubt musterVertreibung ⟨2027, 8, 1⟩ = some ja := by decide +kernel
example : vertreibungErlaubt musterVertreibung ⟨2027, 7, 9⟩ = some nein := by decide +kernel
example : vertreibungErlaubt musterVertreibung ⟨2027, 7, 10⟩ = some ja := by decide +kernel
example : vertreibungErlaubt musterVertreibung ⟨2027, 11, 15⟩ = some ja := by decide +kernel
/-- Jäger: Eine der beiden Arten Lärm genügt; ohne Lärm, aber ohne Automatik und Scharfe, genügt es bei Tageslicht auch. -/
example : vertreibungErlaubt { musterVertreibung with ohneAutomatikUndScharfe := false, knallkoerper := false } ⟨2027, 8, 1⟩ = some ja := by
  decide +kernel
example : vertreibungErlaubt { musterVertreibung with schreckschuss := false, knallkoerper := false } ⟨2027, 8, 1⟩ = some ja := by
  decide +kernel
/-- Weingartenhüter: ohne Tageslicht oder ohne jeden Lärm nicht erlaubt. -/
example : vertreibungErlaubt { musterVertreibung with methode := .weingartenhueter, gemeinde := "Jennersdorf", beiTageslicht := false }
    ⟨2027, 8, 1⟩ = some nein := by decide +kernel
example : vertreibungErlaubt { musterVertreibung with methode := .weingartenhueter, gemeinde := "Jennersdorf", schreckschuss := false, knallkoerper := false } ⟨2027, 8, 1⟩ = some nein := by decide +kernel
example : vertreibungErlaubt musterVertreibung ⟨2027, 11, 16⟩ = some nein := by decide +kernel
example : vertreibungErlaubt musterVertreibung ⟨2024, 7, 3⟩ = none := by decide +kernel
example : vertreibungErlaubt { musterVertreibung with gemeinde := "Jennersdorf" } ⟨2027, 8, 1⟩ = some nein := by decide +kernel
example : vertreibungErlaubt { musterVertreibung with methode := .weingartenhueter, gemeinde := "Jennersdorf" } ⟨2027, 8, 1⟩
    = some ja := by decide +kernel
example : vertreibungErlaubt { musterVertreibung with methode := .weingartenhueter, knallkoerper := false } ⟨2027, 8, 1⟩
    = some offen := by decide +kernel
example : vertreibungErlaubt { musterVertreibung with methode := .luftfahrzeug, gemeinde := "Gols" } ⟨2027, 8, 1⟩ = some ja := by
  decide +kernel
example : vertreibungErlaubt { musterVertreibung with methode := .luftfahrzeug } ⟨2027, 8, 1⟩ = some ja := by decide +kernel
example : vertreibungErlaubt { musterVertreibung with methode := .luftfahrzeug, kleinflugzeugOderKlasse1 := false } ⟨2027, 8, 1⟩
    = some nein := by decide +kernel
example : vertreibungErlaubt { musterVertreibung with methode := .greifvogel } ⟨2027, 8, 1⟩ = some nein := by decide +kernel
example : vertreibungErlaubt { musterVertreibung with methode := .greifvogel, beizaufsicht := true } ⟨2027, 8, 1⟩ = some ja := by
  decide +kernel
example : vertreibungErlaubt { musterVertreibung with reif := nein } ⟨2027, 8, 1⟩ = some nein := by decide +kernel
example : jaegerBedingung false false true = nein := rfl
example : jaegerBedingung false true true = ja := rfl
example : jaegerBedingung false true false = nein := rfl
example : imVertreibungsZeitraum ⟨2027, 11, 15⟩ = true := rfl
example : waffeZulaessig ⟨true, true, 2⟩ = true := rfl
example : waffeZulaessig ⟨true, true, 3⟩ = false := rfl
example : waffeZulaessig ⟨false, false, 1⟩ = false := rfl
example : kontingentFrei 499 500 = true := rfl
example : kontingentFrei 500 500 = false := rfl
example : kontingentFrei 300 300 = false := rfl
example : kontingentFrei 500 900 = false := rfl
example : abschussErlaubt musterAbschuss ⟨2027, 7, 14⟩ = some nein := by decide +kernel
example : abschussErlaubt musterAbschuss ⟨2027, 7, 15⟩ = some ja := by decide +kernel
example : abschussErlaubt musterAbschuss ⟨2027, 11, 16⟩ = some nein := by decide +kernel
example : abschussErlaubt { musterAbschuss with bisher := 500 } ⟨2027, 8, 1⟩ = some nein := by decide +kernel
example : abschussErlaubt musterAbschuss ⟨2024, 7, 3⟩ = none := by decide +kernel
/-- Vierzehn Tage nach Mittwoch, 1. September 2027, ist Mittwoch, 15. September. -/
example : meldungRechtzeitig ⟨2027, 9, 1⟩ ⟨2027, 9, 15⟩ = some ja := by decide +kernel
example : meldungRechtzeitig ⟨2027, 9, 1⟩ ⟨2027, 9, 16⟩ = some nein := by decide +kernel
/-- Vierzehn Tage nach Samstag, 4. September 2027, ist Samstag, 18. September: Am Montag ist es offen. -/
example : meldungRechtzeitig ⟨2027, 9, 4⟩ ⟨2027, 9, 20⟩ = some offen := by decide +kernel
example : meldungRechtzeitig ⟨2024, 7, 3⟩ ⟨2024, 7, 3⟩ = none := rfl
example : netzGeeignet false (.rechteck 25 25) true ⟨2027, 1, 1⟩ = some true := rfl
example : netzGeeignet false (.rechteck 26 20) true ⟨2027, 1, 1⟩ = some false := rfl
example : netzGeeignet false (.vieleck 625) true ⟨2027, 1, 1⟩ = some true := rfl
example : netzGeeignet false (.vieleck 626) true ⟨2027, 1, 1⟩ = some false := rfl
example : netzGeeignet false (.rechteck 10 10) false ⟨2027, 1, 1⟩ = some false := rfl
example : netzGeeignet true (.rechteck 40 40) true ⟨2026, 3, 1⟩ = some true := rfl
example : netzGeeignet true (.rechteck 40 40) true ⟨2026, 3, 2⟩ = some false := rfl
example : netzGeeignet false (.rechteck 25 25) true ⟨2024, 7, 3⟩ = none := rfl
example : kontrolleInDreiTagen ⟨2027, 8, 1⟩ ⟨2027, 8, 4⟩ = true := by decide +kernel
example : kontrolleInDreiTagen ⟨2027, 8, 1⟩ ⟨2027, 8, 5⟩ = false := by decide +kernel
example : beitrag ⟨2025, 4, 1⟩ ⟨2027, 7, 20⟩ false none = some .keiner := by decide +kernel
example : beitrag ⟨2024, 7, 20⟩ ⟨2027, 7, 20⟩ false none = some .voll := by decide +kernel
example : beitrag ⟨2024, 7, 21⟩ ⟨2027, 7, 20⟩ false none = some .keiner := by decide +kernel
/-- Der 1. August 2027 ist ein Sonntag. -/
example : beitrag ⟨2020, 4, 1⟩ ⟨2027, 8, 10⟩ true (some ⟨2027, 8, 2⟩) = some .ermaessigt := by decide +kernel
example : beitrag ⟨2020, 4, 1⟩ ⟨2027, 8, 10⟩ true (some ⟨2027, 8, 3⟩) = some .voll := by decide +kernel
example : beitrag ⟨2020, 4, 1⟩ ⟨2027, 8, 10⟩ true none = some .voll := by decide +kernel
example : beitrag ⟨2020, 4, 1⟩ ⟨2024, 7, 3⟩ true none = none := rfl
example : strafrahmenEuro .netz = some (360, 3600) := rfl
example : strafrahmenEuro .aufzeichnung = some (0, 1100) := rfl

/-! ## Befunde -/

/-- § 16 nennt weder das Jahreskontingent noch die Zeiträume: Die Funktion gibt dafür keinen Rahmen. -/
theorem kontingent_nicht_in_16 : strafrahmenEuro .kontingent = none ∧ strafrahmenEuro .zeitraum = none := ⟨rfl, rfl⟩

/-- Ohne halbautomatische Gewehre und scharfe Munition, aber außerhalb der Dämmerungszeiten: Beide Lesungen des § 3 Abs 1 Z 2
gehen verschieden aus. -/
theorem jaeger_ausserhalb_der_daemmerung_offen (b : Bool) : jaegerBedingung true b false = offen := by
  cases b <;> rfl

example : jaegerBedingung true true false = offen := jaeger_ausserhalb_der_daemmerung_offen true

/-- Ein Netz aus dem alten Bestand mit 40 mm Maschen galt am 1. März 2026 noch als geeignet, am 2. März nicht mehr. -/
theorem alte_netze_ende_2026 :
    netzGeeignet true (.rechteck 40 40) true ⟨2026, 3, 1⟩ = some true ∧
      netzGeeignet true (.rechteck 40 40) true ⟨2026, 3, 2⟩ = some false := ⟨rfl, rfl⟩

/-- Ab 500 eingetragenen Abschüssen ist das Kontingent nicht mehr frei, welche Höchstzahl auch angegeben ist. -/
theorem volles_kontingent_sperrt (b h : Nat) (hb : 500 ≤ b) : kontingentFrei b h = false := by
  unfold kontingentFrei
  simp only [decide_eq_false_iff_not]
  omega

example : kontingentFrei 612 900 = false := volles_kontingent_sperrt 612 900 (by decide)

end AustrianLawLean.BgldWeinbauSchutzG.Weinbaukulturen
