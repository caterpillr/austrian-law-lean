import AustrianLawLean.UrhG.Vervielfaeltigung

/-!
# Reden, Zeitungsartikel, Vorlesen und Musik bei Festen (§§ 43, 44, 47, 48, 50, 53 UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 29. Dezember 2026, CC BY 4.0. § 43 (`NOR40204805`), § 44 (`NOR40041622`),
§ 47 (`NOR40041625`), § 48 (`NOR12024450`), § 50 (`NOR12024452`), § 53 (`NOR12038404`).

* **Reden (§ 43):** öffentliche politische Reden und Reden vor Behörden dürfen zur Information genutzt werden, nicht aber als Sammlung.
* **Zeitungsartikel (§ 44):** Artikel zu Tagesfragen dürfen andere Zeitungen übernehmen, außer die Rechte sind vorbehalten.
* **Vorlesen (§ 50):** ein erschienener Text ohne Eintritt und ohne Erwerbszweck oder für wohltätige Zwecke, und die Mitwirkenden bekommen nichts.
* **Musik bei Festen (§ 53):** ähnlich, außerdem bei kirchlichen und bürgerlichen Feiern ohne Eintritt und für Blasmusik und Chöre der Brauchtumspflege.

`nein` heißt jeweils: Diese Ausnahme hilft nicht. Eine Bewilligung (etwa über die Verwertungsgesellschaft) kann die Aufführung trotzdem erlauben.

## Rechtsprechung

Gelesen als Rechtssätze (RIS Justiz, am 29. Dezember 2026), nicht im Volltext.

* RS0117112: »Broschüren und Flugblätter fallen nicht unter die Nachdruckfreiheit des § 44 Abs 1 UrhG«; Gleiches für einen Text auf einer Website. Deshalb verlangt `pressespiegelGreift` Zeitung oder Zeitschrift.
* RS0076846: Kein Erwerbszweck, wenn in einem Geschäft Radiomusik hauptsächlich zur Unterhaltung des Personals läuft. Das ist eine Wertung (`ohneErwerbszweck`).

## Zweifel

* **„Drehorgeln, Spieldosen“ (§ 53 Abs 1 Z 1):** Die Regel meint Schallträger, mit denen man nicht „persönlich“ spielen kann. Ob eine Musikanlage darunter fällt, ist als Wertung offen gelassen und nicht Teil der Fragen.
* **§ 53 Abs 1 Z 4 „volkstümliche Brauchtumsmusik“:** „zumindest weitaus überwiegend“ ist eine Wertung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 43, 44, 47, 48, 50, 53 UrhG: Reden, Presseartikel, Texte zur Vertonung, Lesung, Musik bei Festen | `lesung_beispiele`, `brauchtum_beispiele`

namespace AustrianLawLean.UrhG.RedenPresseUndMusik

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.UrhG (allesErfuellt verguetungGeschuldet)

/-- § 43 Abs 1: Rede in einer für öffentliche Angelegenheiten zuständigen Versammlung oder in einem Verfahren vor Gericht oder Behörde, oder öffentlich gehaltene politische Rede, zu Informationszwecken.
    * @key 10001848/p43/abs1 -/
def redeNutzungGreift (redeInVersammlungOderVerfahren oeffentlichePolitischeRede zurInformation : Wertung) : Wertung :=
  und (oder redeInVersammlungOderVerfahren oeffentlichePolitischeRede) zurInformation

/-- § 43 Abs 2: Darf ein Schallträger mit einer solchen Rede verbreitet werden? Ohne Einwilligung des Urhebers nein. Mit Einwilligung sagt der Absatz nicht, dass sonst nichts entgegensteht, also `offen`.
    * @key 10001848/p43/abs2 -/
def redeTontraegerVerbreitung (einwilligung : Wertung) : Wertung := match einwilligung with
  | .ja => offen
  | .nein => nein
  | .offen => offen

/-- § 43 Abs 3: Sind Vervielfältigung, Verbreitung und Zurverfügungstellung solcher Reden in Sammlungen ohne den Urheber möglich? Nein, sie sind ihm vorbehalten. Außerhalb von Sammlungen sagt der Absatz nichts.
    * @key 10001848/p43/abs3 -/
def redenInSammlung (inSammlung : Bool) : Wertung := if inSammlung then nein else offen

/-- **Politische Rede:** Die Rede des Bürgermeisters am Marktplatz darf in der Berichterstattung wiedergegeben werden. Ein Sammelband davon braucht den Urheber. -/
theorem rede_beispiele :
    redeNutzungGreift nein ja ja = ja ∧ redeNutzungGreift ja nein ja = ja ∧ redeNutzungGreift nein nein ja = nein ∧ redeNutzungGreift ja ja nein = nein ∧
    redeTontraegerVerbreitung ja = offen ∧ redeTontraegerVerbreitung nein = nein ∧ redeTontraegerVerbreitung offen = offen ∧ redenInSammlung true = nein ∧ redenInSammlung false = offen := by decide

/-- § 44 Abs 1 und 2: Darf eine andere Zeitung oder Zeitschrift den Aufsatz übernehmen (auch vortragen, senden, zur Verfügung stellen)? `tagesfrage`: wirtschaftliche, politische oder religiöse Tagesfrage. `vorbehalt`: ausdrücklich verboten, dafür genügt der Vorbehalt beim Aufsatz oder am Kopf des Blattes.
    * @key 10001848/p44/abs1/satz1
    * @key 10001848/p44/abs1/satz2
    * @key 10001848/p44/abs1/satz3
    * @key 10001848/p44/abs2 -/
def pressespiegelGreift (inZeitungOderZeitschriftEnthalten tagesfrage uebernahmeInZeitungOderZeitschrift : Wertung) (vorbehalt : Bool) : Wertung :=
  allesErfuellt [inZeitungOderZeitschriftEnthalten, tagesfrage, uebernahmeInZeitungOderZeitschrift, ofBool (!vorbehalt)]

/-- § 44 Abs 3: Genießt eine einfache Mitteilung Urheberschutz? Vermischte Nachrichten und Tagesneuigkeiten nicht; § 79 gilt für sie.
    * @key 10001848/p44/abs3/satz1
    * @key 10001848/p44/abs3/satz2 -/
def pressemitteilungUrheberschutz (einfacheMitteilung : Wertung) : Wertung := match einfacheMitteilung with
  | .ja => nein
  | _ => offen

/-- **Artikel übernehmen:** Ein Kommentar zur Budgetpolitik ohne Vorbehalt darf in eine andere Zeitung. Steht am Kopf »Rechte vorbehalten«, nicht. Eine Kurzmeldung hat keinen Urheberschutz. -/
theorem presse_beispiele :
    pressespiegelGreift ja ja ja false = ja ∧ pressespiegelGreift ja ja ja true = nein ∧ pressespiegelGreift ja nein ja false = nein ∧ pressespiegelGreift ja ja nein false = nein ∧ pressespiegelGreift nein ja ja false = nein ∧
    pressemitteilungUrheberschutz ja = nein ∧ pressemitteilungUrheberschutz nein = offen ∧ pressemitteilungUrheberschutz offen = offen := by decide

/-- § 47 Abs 1, 3 und 4: Darf ein Text als Liedtext eines zur Vertonung geschaffenen Werkes genutzt werden? `kleinerTeilOderGeringerUmfang`: kleine Teile eines Sprachwerkes oder Werk von geringem Umfang. `aufSchalltraeger`: Vervielfältigen, Verbreiten oder Zurverfügungstellen mit Hilfe eines Schallträgers. `fuerVertonungBestimmtOderVorbehalt`: etwa Operntext oder mit Vorbehalt erschienen.
    * @key 10001848/p47/abs1
    * @key 10001848/p47/abs3
    * @key 10001848/p47/abs4 -/
def vertonungGreift (kleinerTeilOderGeringerUmfang erschienen : Wertung) (aufSchalltraeger fuerVertonungBestimmtOderVorbehalt : Bool) : Wertung :=
  allesErfuellt [kleinerTeilOderGeringerUmfang, erschienen, ofBool (!aufSchalltraeger), ofBool (!fuerVertonungBestimmtOderVorbehalt)]

/-- § 48: Darf der vertonte Text (kleiner Teil oder geringer Umfang, erschienen) auch ohne die Musik vervielfältigt und verbreitet werden? Z 1 Programm für die Zuhörer am Aufführungsort mit Andeutung der Bestimmung, Z 2 Programm mit Ankündigung der Rundfunksendung, Z 3 Aufschrift oder als solche bezeichnete Beilage zu rechtmäßig hergestellten Schallträgern.
    * @key 10001848/p48/t1/satz1
    * @key 10001848/p48/z1
    * @key 10001848/p48/z2
    * @key 10001848/p48/z3 -/
def liedtextAbdruckGreift (vertontKleinUndErschienen zuhoererProgrammMitAndeutung rundfunkProgramm schalltraegerAufschrift : Wertung) : Wertung :=
  und vertontKleinUndErschienen (oder zuhoererProgrammMitAndeutung (oder rundfunkProgramm schalltraegerAufschrift))

/-- **Anteil des Textdichters (§ 47 Abs 2):** Bekommt der Berechtigte des Musikstücks Entgelt für die Aufführung oder Sendung mit dem Text, gebührt dem Textdichter ein angemessener Anteil. Sonst sagt der Absatz nichts.
    * @key 10001848/p47/abs2 -/
theorem textdichter_anteil : verguetungGeschuldet ja = ja ∧ verguetungGeschuldet nein = offen := by decide

/-- **Liedtexte:** Ein kurzes Gedicht darf vertont und auch im Programmheft abgedruckt werden. Auf einer CD oder als Operntext greift § 47 nicht. -/
theorem liedtext_beispiele :
    vertonungGreift ja ja false false = ja ∧ vertonungGreift ja ja true false = nein ∧ vertonungGreift ja ja false true = nein ∧ vertonungGreift nein ja false false = nein ∧ vertonungGreift ja nein false false = nein ∧
    liedtextAbdruckGreift ja ja nein nein = ja ∧ liedtextAbdruckGreift ja nein ja nein = ja ∧ liedtextAbdruckGreift ja nein nein ja = ja ∧ liedtextAbdruckGreift ja nein nein nein = nein ∧ liedtextAbdruckGreift nein ja ja ja = nein := by decide

/-- § 50 Abs 1 und 2: Öffentliches Vorlesen eines erschienenen Sprachwerkes. Entweder kein Eintritt und kein Entgelt und kein Erwerbszweck, oder der Ertrag ist nur für wohltätige Zwecke bestimmt. Nie, wenn die Mitwirkenden Geld bekommen oder mit einem rechtswidrigen Schallträger.
    * @key 10001848/p50/abs1
    * @key 10001848/p50/abs2 -/
def lesungGreift (erschienen eintrittFrei ohneErwerbszweck ertragNurWohltaetig : Wertung) (mitwirkendeBezahlt rechtswidrigerSchalltraeger : Bool) : Wertung :=
  allesErfuellt [erschienen, oder (und eintrittFrei ohneErwerbszweck) ertragNurWohltaetig, ofBool (!mitwirkendeBezahlt), ofBool (!rechtswidrigerSchalltraeger)]

/-- **Lesung:** Die Gratislesung in der Pfarre geht. Mit Eintritt nur, wenn der ganze Ertrag wohltätig ist. Ein bezahlter Vorleser schließt die Ausnahme aus. -/
theorem lesung_beispiele :
    lesungGreift ja ja ja nein false false = ja ∧ lesungGreift ja nein ja nein false false = nein ∧ lesungGreift ja ja nein nein false false = nein ∧ lesungGreift ja nein nein ja false false = ja ∧
    lesungGreift ja ja ja nein true false = nein ∧ lesungGreift ja ja ja nein false true = nein ∧ lesungGreift nein ja ja nein false false = nein := by decide

/-- § 53 Abs 1 Z 1 bis 3, Abs 2 und 3: Öffentliche Aufführung eines erschienenen Musikstücks. Z 1: Drehorgel, Spieldose oder anderer Schallträger, mit dem man nicht nach Art persönlicher Aufführung spielen kann. Z 2: kirchliche oder bürgerliche Feier oder militärdienstlicher Anlass, Zuhörer ohne Entgelt. Z 3: ohne Entgelt und Erwerbszweck, oder Ertrag nur wohltätig.
    `buehnenOderFilm`: bühnenmäßige Oper oder Aufführung mit einem Film (Abs 3).
    * @key 10001848/p53/abs1/satz1
    * @key 10001848/p53/abs1/z1
    * @key 10001848/p53/abs1/z2
    * @key 10001848/p53/abs1/z3
    * @key 10001848/p53/abs2
    * @key 10001848/p53/abs3 -/
def musikauffuehrungGreift (erschienen mechanischOhneSpielmoeglichkeit feierOderMilitaer eintrittFrei ohneErwerbszweck ertragNurWohltaetig : Wertung) (mitwirkendeBezahlt rechtswidrigerSchalltraeger buehnenOderFilm : Bool) : Wertung :=
  allesErfuellt [erschienen, ofBool (!rechtswidrigerSchalltraeger && !buehnenOderFilm),
    oder mechanischOhneSpielmoeglichkeit (oder (und feierOderMilitaer eintrittFrei)
      (und (oder (und eintrittFrei ohneErwerbszweck) ertragNurWohltaetig) (ofBool (!mitwirkendeBezahlt))))]

/-- § 53 Abs 1 Z 4 und Abs 3: Brauchtumskapelle oder -chor ohne Berufsmusiker mit Zeugnis der Landesregierung, Mitglieder nicht um des Erwerbs willen, überwiegend Brauchtums- oder freie Musik. Lokal eines Erwerbsunternehmens: in Gemeinden über 2500 Einwohnern nie, sonst nur, wenn es keine anderen passenden Räume gibt und der Reingewinn nicht an das Unternehmen geht.
    * @key 10001848/p53/abs1/z4 -/
def brauchtumsauffuehrungGreift (keineBerufsmusikerMitZeugnis nichtUmDesErwerbes ueberwiegendBrauchtumOderFrei : Wertung) (einwohner : Nat) (imErwerbsbetrieb andereRaeume reingewinnAnBetrieb buehnenOderFilm : Bool) : Wertung :=
  allesErfuellt [keineBerufsmusikerMitZeugnis, nichtUmDesErwerbes, ueberwiegendBrauchtumOderFrei, ofBool (!buehnenOderFilm),
    ofBool (!imErwerbsbetrieb || (decide (einwohner ≤ 2500) && !andereRaeume && !reingewinnAnBetrieb))]

/-- **Fest und Konzert:** Freier Eintritt und kein Erwerbszweck: ja. Eintritt für den Verein: nein. Bezahlte Band bei Gratisfest: nein, bei der Feier mit freiem Eintritt aber ja (Z 2 stellt keine Bedingung über Bezahlung). -/
theorem musikfest_beispiele :
    musikauffuehrungGreift ja nein nein ja ja nein false false false = ja ∧ musikauffuehrungGreift ja nein nein nein ja nein false false false = nein ∧ musikauffuehrungGreift ja nein nein ja ja nein true false false = nein ∧
    musikauffuehrungGreift ja nein ja ja nein nein true false false = ja ∧ musikauffuehrungGreift ja nein ja nein nein nein false false false = nein ∧ musikauffuehrungGreift ja ja nein nein nein nein true false false = ja ∧
    musikauffuehrungGreift ja nein nein nein nein ja false false false = ja ∧ musikauffuehrungGreift ja nein nein nein nein ja true false false = nein ∧ musikauffuehrungGreift ja nein ja ja ja nein false true false = nein ∧
    musikauffuehrungGreift ja nein ja ja ja nein false false true = nein ∧ musikauffuehrungGreift nein ja ja ja ja ja false false false = nein := by decide

/-- **Brauchtum:** In der Gemeinde mit 2500 Einwohnern darf die Kapelle im Gasthaus spielen, wenn es keinen anderen Raum gibt und der Gewinn nicht an den Wirt geht; mit 2501 Einwohnern nicht. -/
theorem brauchtum_beispiele :
    brauchtumsauffuehrungGreift ja ja ja 2500 true false false false = ja ∧ brauchtumsauffuehrungGreift ja ja ja 2501 true false false false = nein ∧ brauchtumsauffuehrungGreift ja ja ja 2500 true true false false = nein ∧
    brauchtumsauffuehrungGreift ja ja ja 2500 true false true false = nein ∧ brauchtumsauffuehrungGreift ja ja ja 9000 false true true false = ja ∧ brauchtumsauffuehrungGreift nein ja ja 100 false false false false = nein ∧
    brauchtumsauffuehrungGreift ja nein ja 100 false false false false = nein ∧ brauchtumsauffuehrungGreift ja ja nein 100 false false false false = nein ∧ brauchtumsauffuehrungGreift ja ja ja 100 false false false true = nein := by decide

end AustrianLawLean.UrhG.RedenPresseUndMusik
