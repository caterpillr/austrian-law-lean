import AustrianLawLean.ARGV.Zeitfenster

/-!
# Verkehr, Medien, Fremdenverkehr, Kultur, Gesundheit und Dienstleistungen (ARG-VO, Anlage XI bis XVI)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, Arbeitsruhegesetz-Verordnung (ARG-VO, Gesetzesnummer `10008556`):
Anlage 1 (`NOR40272174`). Gegenüber der Fassung vom 16. April 2019 bis 17. Oktober 2025 (`NOR40213905`) sind in diesen
Abschnitten nur XIV Z 4 (Privatuniversitäten) und XVI Z 24a (Prüfpflichten bei Echtzeitüberweisungen) neu.

Zitate:
* **Anlage, Abschnitt XIII Z 1:** „Alle Tätigkeiten, die zur Aufrechterhaltung des Betriebes und zur Betreuung der Gäste erforderlich sind.“
* **Anlage, Abschnitt XI Z 6:** „Erteilung des Fahrunterrichtes an Samstagen bis 16 Uhr.“
* **Anlage, Abschnitt XVI Z 6 lit b:** „an Samstagen bis 20 Uhr, an Sonn- und Feiertagen von 8 bis 13 Uhr jeweils einschließlich der Abschluß- und Reinigungsarbeiten.“
* **Anlage, Abschnitt XVI Z 7 lit c:** „an Samstagen bis 19 Uhr und an 15 Sonn- bzw. Feiertagen im Jahr alle Tätigkeiten, die zur Herstellung des Konsenses bei Vermittlung von Bestandverträgen über Wohnungen und Geschäftsräume sowie bei Vermittlung des Kaufes, Verkaufes und Tausches von bebauten und unbebauten Grundstücken notwendig sind.“
* **Anlage, Abschnitt XVI Z 23:** „Entgegennahme und Weiterleitung telefonischer Notrufe, Aufträge, Anfragen, Informationen und entsprechendes Telefonservice für alle gesetzlich erlaubten Tätigkeiten.“
* **Anlage, Abschnitt XIV Z 4:** „Jedoch darf ein einzelner Arbeitnehmer zur Betreuung mehrerer Studiengänge insgesamt nur an höchstens sechs Sonntagen pro Jahr beschäftigt werden.“
* **Anlage, Abschnitt XV Z 5:** „Christi Himmelfahrt und Fronleichnam; 15. August, 26. Oktober und 8. Dezember, wenn diese Feiertage auf einen Donnerstag fallen.“
* **Anlage, Abschnitt XI Z 9 lit a:** „Vor Feiertagen, die auf einen Montag fallen, darf am vorhergehenden Samstag eine zweite Schicht gefahren werden, die spätestens um 22 Uhr zu enden hat;“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Die Rechtsprechung steht in `ARGV.Grundregel`. Zur Liste in XIII Z 7 sagt **RS0051786** (`ECLI:AT:OGH0002:1987:RS0051786`):
»Die Aufzählung in Z 7 ist zwar nur eine beispielsweise, doch ist bei der Ausdehnung der Norm auf weitere dort nicht
aufgezählte Betriebsarten wegen ihres Ausnahmecharakters einschränkend vorzugehen.«

## Spannungen

Keine.

## Befunde

* **Gastgewerbe jederzeit (`gastgewerbe_ohne_uhrzeit`):** Die Zeile nennt keine Uhrzeit, nur die Erforderlichkeit.
* **Fahrschule bis 16 Uhr (`fahrschule_samstag`):** Am Samstag bis 16 Uhr, am Sonntag nicht.
* **Friseur nur an zwei Orten (`friseur_nur_bad_bahnhof`):** Badeanstalten sowie Flugplätze und bestimmte Bahnhöfe; in
  Bädern und Hallenbädern und an Bahnhöfen mit verschiedenen Zeiten.
* **Makler (`makler_sonntage`):** Am Samstag bis 19 Uhr, an höchstens 15 Sonn- und Feiertagen im Jahr.
* **Studiengänge (`studiengang_grenzen`):** Höchstens zwei Sonntage je Semester und Studiengang, sechs je Person und Jahr;
  Privatuniversitäten erst seit dem 18. Oktober 2025.
* **Call Center (`callcenter_erlaubte_taetigkeiten`):** Nur für gesetzlich erlaubte Tätigkeiten.
* **Eigene Voraussetzungen (`ziviltechniker_und_expressgut`):** Ziviltechniker lit a und lit b, Expressgut, Spielbanken,
  Ausspielungen und Abdecker haben je eigene Bedingungen.

## Annahmen

* Die Bedingungen sind Angaben des Aufrufers; ohne Angabe bleiben sie offen.
* Bei XIV Z 4 gibt der Aufrufer an, der wievielte Sonntag je Studiengang und Semester und je Person und Jahr es ist.

## Nicht modelliert

* Die Liste der Grenzübergänge, Raststätten und Bahnhöfe der Wechselstuben (XIII Z 5) und der Friseure (XVI Z 6 lit b):
  Der Aufrufer sagt, ob der Ort angeführt ist.
* XI Z 1 lit a bis h nennt die Verkehrsunternehmen; der gemeinsame Schlussteil ist eine Bedingung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Anlage XI bis XVI ARG-VO, OGH RS0051786 | `gastgewerbe_ohne_uhrzeit`, `fahrschule_samstag`, `friseur_nur_bad_bahnhof`, `makler_sonntage`, `studiengang_grenzen`, `callcenter_erlaubte_taetigkeiten`, `ziviltechniker_und_expressgut`

set_option autoImplicit false

namespace AustrianLawLean.ARGV

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-! ## Abschnitt XI: Verkehr -/

/-- XI Z 1 lit a bis h: Verkehrsunternehmen, soweit zur Aufrechterhaltung des Betriebes unbedingt erforderlich.
    @key anl1/z1/lita, anl1/z1/litb, anl1/z1/litc, anl1/z1/litd, anl1/z1/lite, anl1/z1/litf, anl1/z1/litg, anl1/z1/lith, anl1/z1/s1 -/
def verkehrsbetrieb : Posten := { abschnitt := 11, code := 10, lits := [10, 20, 30, 40, 50, 60, 70, 80], forderungen := [[.unbedingtZurAufrechterhaltung]] }
/-- XI Z 1 lit i, j, k: Abschleppdienst, Personenrückholdienst, Garagen. @key anl1/z1/liti, anl1/z1/litj, anl1/z1/litk -/
def abschleppRueckholGaragen : Posten := { abschnitt := 11, code := 10, lits := [90, 100, 110], forderungen := [[.unbedingt]] }
/-- XI Z 2: Straßenbetrieb. @key anl1/z2/satz1 -/
def strassenbetrieb : Posten := { abschnitt := 11, code := 20, forderungen := [[.unbedingtZurAufrechterhaltung]] }
/-- XI Z 2: Mauteinhebung, ohne Bedingung. @key anl1/z2/satz1 -/
def mauteinhebung : Posten := { abschnitt := 11, code := 20 }
/-- XI Z 3 lit a, b, d: Betriebsstoffe, Flüssiggas, Schmierstoffe, Waschanlagen. @key anl1/z3/lita, anl1/z3/litb, anl1/z3/litd, anl1/z3/satz1 -/
def tankstelle : Posten := { abschnitt := 11, code := 30, lits := [10, 20, 40] }
/-- XI Z 3 lit c: Ersatzteile und Zubehör an der Tankstelle. @key anl1/z3/litc -/
def tankstelleErsatzteile : Posten := { abschnitt := 11, code := 30, lits := [30], forderungen := [[.notwendig]] }
/-- XI Z 4 lit a: Material für kontinuierliche Bauvorhaben. @key anl1/z4/lita, anl1/z4/satz1 -/
def gueterBaumaterial : Posten :=
  { abschnitt := 11, code := 40, lits := [10], forderungen := [[.kontinuierlichesBauvorhaben], [.unbedingt], [.mussInRuhe]] }
/-- XI Z 4 lit b: Fortsetzung der Fernfahrt nach unvorhersehbarer Verzögerung. @key anl1/z4/litb -/
def gueterFernfahrt : Posten := { abschnitt := 11, code := 40, lits := [20], forderungen := [[.unvorhersehbareVerzoegerung]] }
/-- XI Z 4 lit c, f: Vieh und verderbliche Lebensmittel, Übersiedlungen. @key anl1/z4/litc, anl1/z4/litf -/
def gueterVerderblich : Posten := { abschnitt := 11, code := 40, lits := [30, 60], forderungen := [[.mussInRuhe]] }
/-- XI Z 4 lit d: Expressgut, wenn die Abgabestellen des Verkehrs es in der Ruhe verlangen. @key anl1/z4/litd -/
def gueterExpress : Posten :=
  { abschnitt := 11, code := 40, lits := [40], forderungen := [[.abgabestellenVerkehr], [.mussInRuhe]] }
/-- XI Z 4 lit e: radioaktive Arzneimittel. @key anl1/z4/lite -/
def gueterArzneimittel : Posten := { abschnitt := 11, code := 40, lits := [50] }
/-- XI Z 4 lit g Sublit aa: Fahrten im Umkreis von 65 km im kombinierten Verkehr. @key anl1/z4/litg/litaa, anl1/z4/litg/satz1 -/
def gueterKombiniertFahrt : Posten := { abschnitt := 11, code := 40, lits := [71], forderungen := [[.kombinierterVerkehr], [.umkreis65km]] }
/-- XI Z 4 lit g Sublit bb: Be- und Entladen im kombinierten Verkehr. @key anl1/z4/litg/litbb -/
def gueterKombiniertLaden : Posten := { abschnitt := 11, code := 40, lits := [72], forderungen := [[.kombinierterVerkehr], [.unbedingt]] }
/-- XI Z 5 lit a, b: Spedition verderblicher Güter und Expressgut. @key anl1/z5/lita, anl1/z5/litb, anl1/z5/satz1 -/
def spedition : Posten := { abschnitt := 11, code := 50, lits := [10, 20], forderungen := [[.mussInRuhe]] }
/-- XI Z 5 lit c: speditionelle Transitabfertigung nach Verzögerung. @key anl1/z5/litc -/
def speditionTransit : Posten := { abschnitt := 11, code := 50, lits := [30], forderungen := [[.verzoegerungImFernverkehr], [.mussInRuhe]] }
/-- XI Z 6: Fahrunterricht an Samstagen bis 16 Uhr. @key anl1/z6/satz1 -/
def fahrschule : Posten := { abschnitt := 11, code := 60, fenster := [{ tag := .samstag, bis := 16 * 60 }] }
/-- XI Z 7: Schiffsführerschulen, Samstag bis 18 Uhr, Sonn- und Feiertag vom 1. April bis 30. September bis 12 Uhr.
    @key anl1/z7/satz1, anl1/z7/satz2 -/
def schiffsfuehrerschule : Posten :=
  { abschnitt := 11, code := 70,
    fenster := [{ tag := .samstag, bis := 18 * 60 }, { tag := .sonnFeiertag, bis := 12 * 60, saison := some ⟨4, 1, 9, 30⟩ }] }
/-- XI Z 9 lit a: zweite Schicht am Samstag vor einem Montagsfeiertag bis 22 Uhr. @key anl1/z9/lita, anl1/z9/satz1 -/
def mineraloelZweiteSchicht : Posten :=
  { abschnitt := 11, code := 90, lits := [10], fenster := [{ tag := .samstagVorMontagsfeiertag, bis := 22 * 60 }] }
/-- XI Z 9 lit b: Tankstellenbelieferung am ersten von zwei Feiertagen. @key anl1/z9/litb -/
def mineraloelDoppelfeiertag : Posten :=
  { abschnitt := 11, code := 90, lits := [20], fenster := [{ tag := .ersterDoppelfeiertag }], forderungen := [[.ausschliesslichTankstellen]] }
/-- XI Z 9 lit c: Sonderfall mit Bewilligung des Landeshauptmanns, längstens bis 22 Uhr. @key anl1/z9/litc -/
def mineraloelBewilligung : Posten :=
  { abschnitt := 11, code := 90, lits := [30], fenster := [{ tag := .jeder, bis := 22 * 60 }],
    forderungen := [[.lhBewilligung], [.erforderlich]] }

/-! ## Abschnitt XII: Medien und Datenverarbeitung -/

/-- XII Z 1: Tageszeitungen. @key anl1/z1/satz1 -/
def tageszeitung : Posten := { abschnitt := 12, code := 10, forderungen := [[.unbedingt], [.nichtAusserhalbMoeglich]] }
/-- XII Z 2, 3, 4: Nachrichten, Rundfunk, Kabel-TV. @key anl1/z2/satz1, anl1/z3/satz1, anl1/z4/satz1 -/
def nachrichtenRundfunk : Posten := { abschnitt := 12, code := 20 }
/-- XII Z 2: die zur Aufrechterhaltung des Betriebes unbedingt erforderlichen Tätigkeiten. @key anl1/z2/satz1 -/
def nachrichtenAufrechterhaltung : Posten := { abschnitt := 12, code := 20, forderungen := [[.unbedingtZurAufrechterhaltung]] }
/-- XII Z 3: Programme gestalten, produzieren und ausstrahlen. @key anl1/z3/satz1 -/
def rundfunk : Posten := { abschnitt := 12, code := 30 }
/-- XII Z 3: die zur Aufrechterhaltung des Betriebes unbedingt erforderlichen Tätigkeiten. @key anl1/z3/satz1 -/
def rundfunkAufrechterhaltung : Posten := { abschnitt := 12, code := 30, forderungen := [[.unbedingtZurAufrechterhaltung]] }
/-- XII Z 4: Kabel-TV, Programme abwickeln und ausstrahlen. @key anl1/z4/satz1 -/
def kabelTv : Posten := { abschnitt := 12, code := 40 }
/-- XII Z 4: die zur Aufrechterhaltung des Betriebes unbedingt erforderlichen Tätigkeiten. @key anl1/z4/satz1 -/
def kabelTvAufrechterhaltung : Posten := { abschnitt := 12, code := 40, forderungen := [[.unbedingtZurAufrechterhaltung]] }
/-- XII Z 5: Datenverarbeitung in Sonderfällen; lit a bis c sind Beispiele. @key anl1/z5/satz1, anl1/z5/satz2, anl1/z5/lita, anl1/z5/litb, anl1/z5/litc, anl1/z5/s1 -/
def edvSonderfall : Posten := { abschnitt := 12, code := 50, lits := [10, 20, 30], forderungen := [[.unumgaenglichFuerFunktionOderMontag]] }
/-- XII Z 6: Gesetzblätter. @key anl1/z6/satz1 -/
def gesetzblaetter : Posten := { abschnitt := 12, code := 60, forderungen := [[.unbedingt], [.nichtAusserhalbMoeglich]] }

/-! ## Abschnitt XIII: Fremdenverkehr, Freizeit, Veranstaltungen -/

/-- XIII Z 1: Gastgewerbe. @key anl1/z1/satz1 -/
def gastgewerbe : Posten := { abschnitt := 13, code := 10, forderungen := [[.erforderlich]] }
/-- XIII Z 2: Reisebüros, Betreuung der anwesenden Reisenden. @key anl1/z2/satz1 -/
def reisebuero : Posten := { abschnitt := 13, code := 20, forderungen := [[.unbedingtesZeitausmass]] }
/-- XIII Z 2: Reisebüros im Internationalen Zentrum Wien an Feiertagen, die dort Werktag sind. @key anl1/z2/satz1 -/
def reisebueroIzw : Posten :=
  { abschnitt := 13, code := 20, fenster := [{ tag := .feiertag }], forderungen := [[.internationalerWerktag]] }
/-- XIII Z 3: Touristeninformation und Zimmervermittlung. @key anl1/z3/satz1 -/
def touristeninfo : Posten := { abschnitt := 13, code := 30, forderungen := [[.befugteStelle], [.unbedingtesZeitausmass]] }
/-- XIII Z 4: Kraftfahrerorganisationen an Grenzübergängen. @key anl1/z4/satz1 -/
def grenzstation : Posten := { abschnitt := 13, code := 40, forderungen := [[.unbedingt], [.nurGrenzuebertritt]] }
/-- XIII Z 5 lit a bis f: Wechselstuben an den angeführten Orten außer Langegg. @key anl1/z5/satz1, anl1/z5/lita, anl1/z5/litb, anl1/z5/litc, anl1/z5/litd, anl1/z5/lite, anl1/z5/litf -/
def wechselstube : Posten := { abschnitt := 13, code := 50, lits := [10, 20, 30, 40, 50, 60], forderungen := [[.angefuehrterOrt]] }
/-- XIII Z 5 lit c: die Wechselstube in Langegg, nur vom 1. Mai bis 30. September. @key anl1/z5/litc -/
def wechselstubeLangegg : Posten :=
  { abschnitt := 13, code := 50, lits := [30], fenster := [{ tag := .jeder, saison := some ⟨5, 1, 9, 30⟩ }],
    forderungen := [[.ortLangegg]] }
/-- XIII Z 6: Bäder, Saunen, Erholungszentren. @key anl1/z6/satz1 -/
def baeder : Posten := { abschnitt := 13, code := 60 }
/-- XIII Z 6: Schwimmunterricht an Samstagen bis 18 Uhr. @key anl1/z6/satz1 -/
def schwimmunterricht : Posten := { abschnitt := 13, code := 60, fenster := [{ tag := .samstag, bis := 18 * 60 }] }
/-- XIII Z 6: Fußpflege, Kosmetik, Massage während der Betriebszeiten. @key anl1/z6/satz1 -/
def badKosmetik : Posten := { abschnitt := 13, code := 60, forderungen := [[.betriebszeit]] }
/-- XIII Z 7: Freizeit- und Fremdenverkehrsbetriebe (Beispielliste). @key anl1/z7/satz1 -/
def freizeitbetrieb : Posten := { abschnitt := 13, code := 70, forderungen := [[.unbedingt]] }
/-- XIII Z 8: Veranstaltungen für Verkehrssicherheit und Umweltschutz, ohne Gewerbe. @key anl1/z8 -/
def sicherheitsveranstaltung : Posten :=
  { abschnitt := 13, code := 80, forderungen := [[.unbedingt], [.keineGewerblicheBetaetigung]] }
/-- XIII Z 9, 10, 11: Schaustellungen und Sport, Spielbanken, Ausspielungen. @key anl1/z9/satz1, anl1/z10/satz1, anl1/z11/satz1 -/
def veranstaltungUndSpiel : Posten := { abschnitt := 13, code := 90, forderungen := [[.unbedingt]] }
/-- XIII Z 10: Spielbanken und Buchmacher. @key anl1/z10/satz1 -/
def spielbanken : Posten := { abschnitt := 13, code := 100, forderungen := [[.unbedingt]] }
/-- XIII Z 11: Ausspielungen nach dem Glücksspielgesetz. @key anl1/z11/satz1 -/
def ausspielungen : Posten := { abschnitt := 13, code := 110, forderungen := [[.unbedingt]] }
/-- XIII Z 12: Kongresse, Seminare, Tagungen. @key anl1/z12 -/
def kongress : Posten := { abschnitt := 13, code := 120, forderungen := [[.unbedingt]] }

/-! ## Abschnitt XIV: Kunst, Kultur, Bildung -/

/-- XIV Z 1 lit a bis c: Varieté, Konzerte, Museen und Ausstellungen. @key anl1/z1/lita, anl1/z1/litb, anl1/z1/litc, anl1/z1/s2 -/
def kultur : Posten := { abschnitt := 14, code := 10, lits := [10, 20, 30], forderungen := [[.unbedingt]] }
/-- XIV Z 1 lit d: Theaterkartenbüro. @key anl1/z1/litd -/
def theaterkartenbuero : Posten :=
  { abschnitt := 14, code := 10, lits := [40],
    fenster := [{ tag := .samstag, bis := 19 * 60 }, { tag := .sonnFeiertag, von := 10 * 60, bis := 19 * 60 }],
    forderungen := [[.unbedingt]] }
/-- XIV Z 2 lit a: Filmproduktion, mit den unumgänglich nötigen Personen. @key anl1/z2/lita, anl1/z2/satz1 -/
def filmproduktion : Posten := { abschnitt := 14, code := 20, lits := [10], forderungen := [[.unbedingtNotwendigePersonen]] }
/-- XIV Z 2 lit b: Filmleihanstalt. @key anl1/z2/litb -/
def filmverleih : Posten := { abschnitt := 14, code := 20, lits := [20] }
/-- XIV Z 3: Kino, Vorführanlage. @key anl1/z3/satz1 -/
def kinoVorfuehrung : Posten := { abschnitt := 14, code := 30 }
/-- XIV Z 3: Kino, übriges Personal. @key anl1/z3/satz1 -/
def kinoPersonal : Posten := { abschnitt := 14, code := 30, forderungen := [[.unbedingt]] }
/-- XIV Z 4: berufsbegleitende Studiengänge von Fachhochschulen an Samstagen bis 18 Uhr. @key anl1/z4/satz1 -/
def studiengangSamstag : Posten :=
  { abschnitt := 14, code := 40, fenster := [{ tag := .samstag, bis := 18 * 60 }], forderungen := [[.unbedingt]] }
/-- XIV Z 4: Privatuniversitäten, seit 18. Oktober 2025. @key anl1/z4/satz1 -/
def studiengangPrivatuni : Posten := { studiengangSamstag with seit := novelle2025 }

/-- XIV Z 4: Blockseminar am Sonntag von 8 bis 16 Uhr, höchstens zwei Sonntage je Semester und Studiengang (`imSemester`)
    und sechs je Arbeitnehmer im Jahr (`imJahr`). `privatuni`: Studiengang einer Privatuniversität (seit 18. Oktober 2025).
    @key anl1/z4/satz1, anl1/z4/satz2 -/
def blockseminar (privatuni : Bool) (faellt unbedingt : Wertung) (d : Datum) (m : Nat) (imSemester imJahr : Option Nat) :
    Option Wertung :=
  (zulaessig
      { abschnitt := 14, code := 40, fenster := [{ tag := .sonntag, von := 8 * 60, bis := 16 * 60, hoechstens := some 2 }],
        seit := if privatuni then novelle2025 else anlageGelesenAb }
      (.und faellt unbedingt) (fun _ => .offen) none d m imSemester).map (fun w => .und w (zahlPasst (some 6) imJahr))

/-! ## Abschnitt XV: Gesundheit -/

/-- XV Z 1: Krankenanstalten und Kuranstalten. @key anl1/z1/satz1 -/
def krankenanstalt : Posten := { abschnitt := 15, code := 10, forderungen := [[.unbedingt]] }
/-- XV Z 2: Apotheken. @key anl1/z2/satz1 -/
def apotheke : Posten := { abschnitt := 15, code := 20 }
/-- XV Z 3: Blutspendedienste. @key anl1/z3/satz1 -/
def blutspende : Posten := { abschnitt := 15, code := 30, forderungen := [[.unbedingt]] }
/-- XV Z 4: Zahntechniker. @key anl1/z4/satz1 -/
def zahntechniker : Posten := { abschnitt := 15, code := 40, forderungen := [[.dringend]] }
/-- XV Z 5: Wäschereien für den Gesundheitsdienst an bestimmten Feiertagen. @key anl1/z5/satz1, anl1/z5/satz2 -/
def waescherei : Posten := { abschnitt := 15, code := 50, fenster := [{ tag := .waescherei }] }
/-- XV Z 6, 8: Bestatter und Abdecker, unaufschiebbare Arbeiten. @key anl1/z6/satz1, anl1/z8 -/
def bestatterAbdecker : Posten := { abschnitt := 15, code := 60, forderungen := [[.unaufschiebbar]] }
/-- XV Z 7: Tierkörperverwertung. @key anl1/z7/satz1 -/
def tierkoerper : Posten := { abschnitt := 15, code := 70, forderungen := [[.sonstVerderben]] }
/-- XV Z 8: Abdecker. @key anl1/z8 -/
def abdecker : Posten := { abschnitt := 15, code := 80, forderungen := [[.unaufschiebbar]] }
/-- XV Z 9: Schädlingsbekämpfung. @key anl1/z9/satz1 -/
def schaedlingsbekaempfung : Posten :=
  { abschnitt := 15, code := 90, forderungen := [[.nichtImRegelablaufMoeglich], [.nichtBisSamstag15]] }
/-- XV Z 10: Ordinationen im Bereitschaftsdienst. @key anl1/z10/satz1 -/
def ordinationBereitschaft : Posten :=
  { abschnitt := 15, code := 100, forderungen := [[.unbedingt], [.bereitschaftsdienst]] }
/-- XV Z 10a: Gruppenpraxen. @key anl1/z10a -/
def gruppenpraxis : Posten := { abschnitt := 15, code := 101, forderungen := [[.unbedingt]] }
/-- XV Z 11: Aufbereitung von Medizinprodukten für den OP. @key anl1/z11/satz1 -/
def medizinprodukte : Posten := { abschnitt := 15, code := 110 }

/-! ## Abschnitt XVI: Dienstleistungen -/

/-- XVI Z 1: pastorale Dienste. @key anl1/z1/satz1 -/
def pastoral : Posten := { abschnitt := 16, code := 10, forderungen := [[.erforderlich]] }
/-- XVI Z 2: Sozialdienste gemeinnütziger Einrichtungen. @key anl1/z2/satz1 -/
def sozialdienst : Posten := { abschnitt := 16, code := 20, forderungen := [[.unbedingt]] }
/-- XVI Z 3: Fotografen. @key anl1/z3/satz1 -/
def fotograf : Posten := { abschnitt := 16, code := 30, forderungen := [[.veranstaltungMitBestellungen]] }
/-- XVI Z 4 lit a: Rauchfangkehrer, Störungen. @key anl1/z4/lita, anl1/z4/satz1 -/
def rauchfangStoerung : Posten := { abschnitt := 16, code := 40, lits := [10], forderungen := [[.unaufschiebbar]] }
/-- XVI Z 4 lit b: Rauchfangkehrer in Betrieben. @key anl1/z4/litb -/
def rauchfangBetrieb : Posten := { abschnitt := 16, code := 40, lits := [20], forderungen := [[.nurZuBestimmterZeit]] }
/-- XVI Z 5: Detektive und Bewachung. @key anl1/z5/satz1 -/
def bewachung : Posten := { abschnitt := 16, code := 50, forderungen := [[.notwendig], [.nichtAusserhalbMoeglich]] }
/-- XVI Z 6 lit a: Friseure in Badeanstalten am Samstag bis 20 Uhr. @key anl1/z6/lita, anl1/z6/satz1 -/
def friseurBadSamstag : Posten :=
  { abschnitt := 16, code := 60, lits := [10], fenster := [{ tag := .samstag, bis := 20 * 60 }], forderungen := [[.badOeffnungszeit]] }
/-- XVI Z 6 lit a: Friseure in Hallenbädern an Sonn- und Feiertagen von 8 bis 13 Uhr. @key anl1/z6/lita -/
def friseurHallenbadSonntag : Posten :=
  { abschnitt := 16, code := 60, lits := [10], fenster := [{ tag := .sonnFeiertag, von := 8 * 60, bis := 13 * 60 }] }
/-- XVI Z 6 lit b: Friseure auf internationalen Flugplätzen und angeführten Bahnhöfen. @key anl1/z6/litb -/
def friseurBahnhof : Posten :=
  { abschnitt := 16, code := 60, lits := [20],
    fenster := [{ tag := .samstag, bis := 20 * 60 }, { tag := .sonnFeiertag, von := 8 * 60, bis := 13 * 60 }],
    forderungen := [[.angefuehrterOrt]] }
/-- XVI Z 7 lit a, b: Vermietung von Ferienappartements, Mieter- und Eigentümerversammlungen.
    @key anl1/z7/lita, anl1/z7/litb, anl1/z7/satz1 -/
def immobilienVersammlung : Posten := { abschnitt := 16, code := 70, lits := [10, 20] }
/-- XVI Z 7 lit c: Vermittlung bis Samstag 19 Uhr und an 15 Sonn- oder Feiertagen. @key anl1/z7/litc -/
def immobilienVermittlung : Posten :=
  { abschnitt := 16, code := 70, lits := [30],
    fenster := [{ tag := .samstag, bis := 19 * 60 }, { tag := .sonnFeiertag, hoechstens := some 15 }],
    forderungen := [[.notwendig]] }
/-- XVI Z 8: gesetzliche Pflichtprüfungen in der ersten Jahreshälfte. @key anl1/z8 -/
def pflichtpruefung : Posten :=
  { abschnitt := 16, code := 80, fenster := [{ tag := .jeder, saison := some ⟨1, 1, 6, 30⟩ }], forderungen := [[.unbedingt]] }
/-- XVI Z 9 lit a: Tätigkeiten im Auftrag einer Gebietskörperschaft oder im öffentlichen Interesse. @key anl1/z9/lita, anl1/z9/satz1 -/
def ziviltechniker : Posten :=
  { abschnitt := 16, code := 90, lits := [10], fenster := [{ tag := .wochenende }],
    forderungen := [[.auftragOderOeffentlichesInteresse], [.nurAmWochenendeMoeglich]] }
/-- XVI Z 9 lit b: Messungen ohne Zusammenhang mit der Bauwirtschaft. @key anl1/z9/litb -/
def ziviltechnikerMessung : Posten :=
  { abschnitt := 16, code := 90, lits := [20], fenster := [{ tag := .wochenende }],
    forderungen := [[.nichtBauwirtschaft], [.nurAmWochenendeMoeglich]] }
/-- XVI Z 10 lit a Sublit aa: Kfz-Pannendienst. @key anl1/z10/lita/litaa, anl1/z10/lita/satz1, anl1/z10/satz1 -/
def pannendienst : Posten :=
  { abschnitt := 16, code := 100, lits := [11],
    forderungen := [[.notdienst], [.unaufschiebbar], [.unvorhersehbar], [.kurzfristig]] }
/-- XVI Z 10 lit a Sublit bb: Ersatzteile beim Pannendienst. @key anl1/z10/lita/litbb -/
def pannenErsatzteile : Posten := { abschnitt := 16, code := 100, lits := [12], forderungen := [[.notwendig]] }
/-- XVI Z 10 lit b, c, d, f: Installationen, Sendeanlagen, Aufzüge, landwirtschaftliche Maschinen.
    @key anl1/z10/litb, anl1/z10/litc/satz1, anl1/z10/litc/litaa, anl1/z10/litc/litbb, anl1/z10/litc/litcc, anl1/z10/litd, anl1/z10/litf -/
def reparaturStoerung : Posten := { abschnitt := 16, code := 100, lits := [20, 31, 32, 33, 40, 60], forderungen := [[.unaufschiebbar]] }
/-- XVI Z 10 lit e: Rolltreppen im öffentlichen Interesse. @key anl1/z10/lite -/
def rolltreppe : Posten :=
  { abschnitt := 16, code := 100, lits := [50], forderungen := [[.unaufschiebbar], [.oeffentlichesInteresse]] }
/-- XVI Z 11: Reinigung und Schneeräumung. @key anl1/z11/satz1 -/
def schneeraeumung : Posten := { abschnitt := 16, code := 110, forderungen := [[.nichtAusserhalbAusSicherheitOderVerkehr]] }
/-- XVI Z 12: Umstellen der öffentlichen Uhren. @key anl1/z12 -/
def uhren : Posten :=
  { abschnitt := 16, code := 120, fenster := [{ tag := .wochenende }], forderungen := [[.vonVerordnungFestgesetzt]] }
/-- XVI Z 13 lit a: Montage der Weihnachtsbeleuchtung an Samstagen und zwei Sonntagen. @key anl1/z13/lita, anl1/z13/satz1, anl1/z13/s1 -/
def weihnachtsMontage : Posten :=
  { abschnitt := 16, code := 130, lits := [10], fenster := [{ tag := .samstag }, { tag := .sonntag, hoechstens := some 2 }],
    forderungen := [[.behoerdlichBewilligt], [.imBewilligtenZeitraum]] }
/-- XVI Z 13 lit b: Demontage an Samstagen. @key anl1/z13/litb -/
def weihnachtsDemontage : Posten :=
  { abschnitt := 16, code := 130, lits := [20], fenster := [{ tag := .samstag }], forderungen := [[.behoerdlichBewilligt], [.imBewilligtenZeitraum]] }
/-- XVI Z 14 lit a: Notare, gesetzlicher Auftrag oder öffentliches Interesse. @key anl1/z14/lita, anl1/z14/satz1 -/
def notarAuftrag : Posten :=
  { abschnitt := 16, code := 140, lits := [10], forderungen := [[.unaufschiebbar], [.voruebergehend], [.gesetzlicherAuftrag]] }
/-- XVI Z 14 lit b: Notare in außergewöhnlichen dringenden Fällen. @key anl1/z14/litb -/
def notarDringend : Posten :=
  { abschnitt := 16, code := 140, lits := [20],
    forderungen := [[.unaufschiebbar], [.voruebergehend], [.dringendAussergewoehnlich],
      [.nichtAusserhalbMoeglich, .unzumutbarZuVerschieben]] }
/-- XVI Z 15 lit a: Forschung an Banknoten. @key anl1/z15/lita, anl1/z15/satz1 -/
def nationalbankForschung : Posten := { abschnitt := 16, code := 150, lits := [10] }
/-- XVI Z 15 lit b: dringende Aufgaben im öffentlichen Interesse. @key anl1/z15/litb -/
def nationalbankAufgaben : Posten := { abschnitt := 16, code := 150, lits := [20], forderungen := [[.dringendImOeffentlichenInteresse]] }
/-- XVI Z 15 lit b: die damit unmittelbar zusammenhängenden Tätigkeiten, soweit unbedingt nötig. @key anl1/z15/litb -/
def nationalbankNebentaetigkeiten : Posten :=
  { abschnitt := 16, code := 150, lits := [20], forderungen := [[.dringendImOeffentlichenInteresse], [.unbedingt]] }
/-- XVI Z 15 lit c Sublit aa: Informationsveranstaltungen am Samstag bis 19 Uhr, höchstens zwölf Samstage je Person.
    @key anl1/z15/litc/satz1, anl1/z15/litc/litaa -/
def nationalbankSamstag : Posten :=
  { abschnitt := 16, code := 150, lits := [31], fenster := [{ tag := .samstag, bis := 19 * 60, hoechstens := some 12 }] }
/-- XVI Z 15 lit c Sublit bb: an Sonn- und Feiertagen, höchstens acht je Person. @key anl1/z15/litc/litbb -/
def nationalbankSonntag : Posten :=
  { abschnitt := 16, code := 150, lits := [32], fenster := [{ tag := .sonnFeiertag, hoechstens := some 8 }] }
/-- XVI Z 16: Wahlen und Volksbegehren. @key anl1/z16/satz1 -/
def wahlen : Posten := { abschnitt := 16, code := 160, forderungen := [[.unbedingt]] }
/-- XVI Z 17: Überwachung durch die Interessenvertretungen. @key anl1/z17 -/
def interessenvertretung : Posten := { abschnitt := 16, code := 170, forderungen := [[.gesetzlicheAufgabe]] }
/-- XVI Z 17a: Baustellenkontrollen der BUAK. @key anl1/z17a -/
def buakKontrolle : Posten := { abschnitt := 16, code := 171 }
/-- XVI Z 18: Jahresabschluss am 1. und 6. Jänner. @key anl1/z18/satz1 -/
def kreditunternehmenAbschluss : Posten :=
  { abschnitt := 16, code := 180, fenster := [{ tag := .jahresabschlussTag }], forderungen := [[.unaufschiebbar]] }
/-- XVI Z 19: Banken im Internationalen Zentrum Wien. @key anl1/z19 -/
def bankenIzw : Posten :=
  { abschnitt := 16, code := 190, fenster := [{ tag := .feiertag }], forderungen := [[.internationalerWerktag]] }
/-- XVI Z 20, 21: Kreditkartenunternehmen und Verwertungsgesellschaften. @key anl1/z20, anl1/z21/satz1 -/
def kreditkartenVerwertung : Posten := { abschnitt := 16, code := 200 }
/-- XVI Z 22: Journaldienst eines Mitarbeiters bei erhöhtem Aufkommen. @key anl1/z22/satz1 -/
def journaldienstVerkehr : Posten :=
  { abschnitt := 16, code := 220, fenster := [{ tag := .wochenendeOderFeiertag }],
    forderungen := [[.erhoehtesAufkommen], [.einMitarbeiter]] }
/-- XVI Z 23: Call Center. @key anl1/z23/satz1 -/
def callCenter : Posten := { abschnitt := 16, code := 230, forderungen := [[.erlaubteTaetigkeiten]] }
/-- XVI Z 24 lit a bis e: Bank- und Börsegeschäfte an Werktagsfeiertagen. @key anl1/z24/satz1, anl1/z24/lita, anl1/z24/litb, anl1/z24/litc, anl1/z24/litd, anl1/z24/lite -/
def boersegeschaefte : Posten :=
  { abschnitt := 16, code := 240, lits := [10, 20, 30, 40, 50], fenster := [{ tag := .werktagsFeiertag }], forderungen := [[.nichtAnWerktagen]] }
/-- XVI Z 24a: Prüfpflichten bei Echtzeitüberweisungen, seit 18. Oktober 2025. @key anl1/z24a -/
def echtzeitPruefung : Posten :=
  { abschnitt := 16, code := 241, fenster := [{ tag := .wochenendeOderFeiertag }],
    forderungen := [[.unbedingt], [.nichtAnWerktagen]], seit := novelle2025 }
/-- XVI Z 25: Call-Shop. @key anl1/z25/satz1 -/
def callShop : Posten := { abschnitt := 16, code := 250 }
/-- XVI Z 26: Fußpflege, Kosmetik, Massage in Hotels und Wellnessbetrieben. @key anl1/z26/satz1 -/
def hotelKosmetik : Posten := { abschnitt := 16, code := 260, forderungen := [[.erforderlich], [.hotelOderWellness], [.nichtInBadErfasst]] }
/-- XVI Z 27: Wetterdienst. @key anl1/z27 -/
def wetterdienst : Posten := { abschnitt := 16, code := 270, forderungen := [[.unbedingt]] }
/-- XVI Z 28 lit a: Vorbereitung der Kontakte durch die Familiengerichtshilfe. @key anl1/z28/lita, anl1/z28/satz1 -/
def familienVorbereitung : Posten := { abschnitt := 16, code := 280, lits := [10], forderungen := [[.unbedingt]] }
/-- XVI Z 28 lit b, c: Verständigung und Übergabe des Kindes. @key anl1/z28/litb, anl1/z28/litc -/
def familienUebergabe : Posten := { abschnitt := 16, code := 280, lits := [20, 30] }
/-- XVI Z 28 lit d: Anleitung der Eltern. @key anl1/z28/litd -/
def familienAnleitung : Posten := { abschnitt := 16, code := 280, lits := [40], forderungen := [[.nichtAusserhalbMoeglich]] }
/-- XVI Z 28 lit e: Kontaktaufnahme und Kontaktbeobachtung bei Erhebungen. @key anl1/z28/lite -/
def familienErhebung : Posten :=
  { abschnitt := 16, code := 280, lits := [50], forderungen := [[.richterAuftragOderBesondereUmstaende]] }
/-- XVI Z 29 lit a: Sozialpädagogik bei Krisen im Vollzug. @key anl1/z29/lita, anl1/z29/satz1 -/
def vollzugKrise : Posten := { abschnitt := 16, code := 290, lits := [10], forderungen := [[.notwendig]] }
/-- XVI Z 29 lit b bis d: Sozialkontakte, Lernen, Freizeit im Vollzug. @key anl1/z29/litb, anl1/z29/litc, anl1/z29/litd -/
def vollzugFoerderung : Posten := { abschnitt := 16, code := 290, lits := [20, 30, 40] }
/-- XVI Z 30 lit a: Beratung bei Hausdurchsuchungen. @key anl1/z30/lita, anl1/z30/satz1 -/
def justizDurchsuchung : Posten :=
  { abschnitt := 16, code := 300, lits := [10], forderungen := [[.notwendig], [.hausdurchsuchungInRuhe]] }
/-- XVI Z 30 lit b: Vorbesprechungen zu Hausdurchsuchungen. @key anl1/z30/litb/satz1, anl1/z30/litb/satz2 -/
def justizVorbesprechung : Posten := { abschnitt := 16, code := 300, lits := [20], forderungen := [[.notwendig], [.terminInRuhe]] }

/-- Alle gerechneten Zeilen dieses Moduls. -/
def postenDienste : List Posten :=
  [verkehrsbetrieb, abschleppRueckholGaragen, strassenbetrieb, mauteinhebung, tankstelle, tankstelleErsatzteile,
   gueterBaumaterial, gueterFernfahrt, gueterVerderblich, gueterExpress, gueterArzneimittel, gueterKombiniertFahrt, gueterKombiniertLaden,
   spedition, speditionTransit, fahrschule, schiffsfuehrerschule, mineraloelZweiteSchicht, mineraloelDoppelfeiertag,
   mineraloelBewilligung, tageszeitung, nachrichtenRundfunk, nachrichtenAufrechterhaltung, rundfunk,
   rundfunkAufrechterhaltung, kabelTv, kabelTvAufrechterhaltung, edvSonderfall, gesetzblaetter, gastgewerbe, reisebuero,
   reisebueroIzw, touristeninfo, grenzstation, wechselstube, wechselstubeLangegg, baeder, schwimmunterricht, badKosmetik, freizeitbetrieb,
   sicherheitsveranstaltung, veranstaltungUndSpiel, spielbanken, ausspielungen, kongress, kultur, theaterkartenbuero, filmproduktion, filmverleih,
   kinoVorfuehrung, kinoPersonal, studiengangSamstag, studiengangPrivatuni, krankenanstalt, apotheke, blutspende,
   zahntechniker, waescherei, bestatterAbdecker, tierkoerper, abdecker, schaedlingsbekaempfung, ordinationBereitschaft, gruppenpraxis,
   medizinprodukte, pastoral, sozialdienst, fotograf, rauchfangStoerung, rauchfangBetrieb, bewachung, friseurBadSamstag,
   friseurHallenbadSonntag, friseurBahnhof, immobilienVersammlung, immobilienVermittlung, pflichtpruefung, ziviltechniker, ziviltechnikerMessung,
   pannendienst, pannenErsatzteile, reparaturStoerung, rolltreppe, schneeraeumung, uhren, weihnachtsMontage,
   weihnachtsDemontage, notarAuftrag, notarDringend, nationalbankForschung, nationalbankAufgaben, nationalbankNebentaetigkeiten, nationalbankSamstag,
   nationalbankSonntag, wahlen, interessenvertretung, buakKontrolle, kreditunternehmenAbschluss, bankenIzw,
   kreditkartenVerwertung, journaldienstVerkehr, callCenter, boersegeschaefte, echtzeitPruefung, callShop, hotelKosmetik,
   wetterdienst, familienVorbereitung, familienUebergabe, familienAnleitung, familienErhebung, vollzugKrise,
   vollzugFoerderung, justizDurchsuchung, justizVorbesprechung]

/-- **Satz (Gastgewerbe):** Die Zeile nennt keine Uhrzeit: Sonntag früh und spätabends gleich, mit Erforderlichkeit `ja`,
    ohne `nein`, unbekannt `offen`. -/
theorem gastgewerbe_ohne_uhrzeit :
    (zulaessig gastgewerbe .ja (fun _ => .ja) none ⟨2027, 1, 3⟩ 0 none,
     zulaessig gastgewerbe .ja (fun _ => .ja) none ⟨2027, 1, 3⟩ 1439 none,
     zulaessig gastgewerbe .ja (fun _ => .nein) none ⟨2027, 1, 3⟩ 600 none,
     zulaessig gastgewerbe .ja (fun _ => .offen) none ⟨2027, 1, 3⟩ 600 none)
      = (some .ja, some .ja, some .nein, some .offen) := by decide

/-- **Satz (Fahrschule):** Am Samstag, 2. Jänner 2027, bis 16 Uhr ja, um 16 Uhr nein; am Sonntag nein. -/
theorem fahrschule_samstag :
    (zulaessig fahrschule .ja (fun _ => .ja) none ⟨2027, 1, 2⟩ (16 * 60 - 1) none,
     zulaessig fahrschule .ja (fun _ => .ja) none ⟨2027, 1, 2⟩ (16 * 60) none,
     zulaessig fahrschule .ja (fun _ => .ja) none ⟨2027, 1, 3⟩ 600 none) = (some .ja, some .nein, some .nein) := by decide

/-- **Satz (Friseur):** Am Sonntag nur im Hallenbad und an angeführten Orten von 8 bis 13 Uhr; die Zeile für Bäder am
    Samstag erfasst den Sonntag nicht, ein nicht angeführter Ort hilft nicht. -/
theorem friseur_nur_bad_bahnhof :
    (zulaessig friseurHallenbadSonntag .ja (fun _ => .ja) none ⟨2027, 1, 3⟩ (13 * 60 - 1) none,
     zulaessig friseurHallenbadSonntag .ja (fun _ => .ja) none ⟨2027, 1, 3⟩ (13 * 60) none,
     zulaessig friseurBahnhof .ja (fun _ => .nein) none ⟨2027, 1, 3⟩ 600 none,
     zulaessig friseurBadSamstag .ja (fun _ => .ja) none ⟨2027, 1, 3⟩ 600 none)
      = (some .ja, some .nein, some .nein, some .nein) := by decide

/-- **Satz (Makler):** Der fünfzehnte Sonntag zählt, der sechzehnte nicht; am Samstag bis 19 Uhr unabhängig von der Zahl. -/
theorem makler_sonntage :
    (zulaessig immobilienVermittlung .ja (fun _ => .ja) none ⟨2027, 1, 3⟩ 600 (some 15),
     zulaessig immobilienVermittlung .ja (fun _ => .ja) none ⟨2027, 1, 3⟩ 600 (some 16),
     zulaessig immobilienVermittlung .ja (fun _ => .ja) none ⟨2027, 1, 3⟩ 600 none,
     zulaessig immobilienVermittlung .ja (fun _ => .ja) none ⟨2027, 1, 2⟩ (19 * 60 - 1) none,
     zulaessig immobilienVermittlung .ja (fun _ => .ja) none ⟨2027, 1, 2⟩ (19 * 60) none)
      = (some .ja, some .nein, some .offen, some .ja, some .nein) := by decide

/-- **Satz (Blockseminar):** Zweiter Sonntag im Semester und sechster im Jahr gehen, der dritte oder siebente nicht;
    Privatuniversitäten vor dem 18. Oktober 2025 nicht. -/
theorem studiengang_grenzen :
    (blockseminar false .ja .ja ⟨2027, 1, 3⟩ (8 * 60) (some 2) (some 6),
     blockseminar false .ja .ja ⟨2027, 1, 3⟩ (8 * 60) (some 3) (some 6),
     blockseminar false .ja .ja ⟨2027, 1, 3⟩ (8 * 60) (some 2) (some 7),
     blockseminar false .ja .ja ⟨2027, 1, 3⟩ (16 * 60) (some 1) (some 1),
     blockseminar true .ja .ja ⟨2025, 10, 12⟩ 600 (some 1) (some 1))
      = (some .ja, some .nein, some .nein, some .nein, some .nein) := by decide

/-- **Satz (Call Center):** Die Arbeit hängt an den gesetzlich erlaubten Tätigkeiten: ohne Angabe offen. -/
theorem callcenter_erlaubte_taetigkeiten :
    (zulaessig callCenter .ja (fun _ => .ja) none ⟨2027, 1, 6⟩ 600 none,
     zulaessig callCenter .ja (fun _ => .offen) none ⟨2027, 1, 6⟩ 600 none,
     zulaessig callCenter .ja (fun _ => .nein) none ⟨2027, 1, 6⟩ 600 none) = (some .ja, some .offen, some .nein) := by decide

/-- **Satz (Zeilen und Bedingungen):** Jede gerechnete Zeile dieses Moduls mit Abschnitt, Ziffer und ihren Bedingungen
    (außen müssen alle vorliegen, innen genügt eine). Die Tabelle hält die Kodierung fest; dass sie zum Text passt,
    prüft sie nicht. -/
theorem zeilen_dienste :
    postenDienste.map Posten.zeile
      =
     [(11010, [[.unbedingtZurAufrechterhaltung]]), (11010, [[.unbedingt]]), (11020,
      [[.unbedingtZurAufrechterhaltung]]), (11020, []), (11030, []), (11030, [[.notwendig]]), (11040,
      [[.kontinuierlichesBauvorhaben], [.unbedingt], [.mussInRuhe]]), (11040, [[.unvorhersehbareVerzoegerung]]),
      (11040, [[.mussInRuhe]]), (11040, [[.abgabestellenVerkehr], [.mussInRuhe]]), (11040, []), (11040,
      [[.kombinierterVerkehr], [.umkreis65km]]), (11040, [[.kombinierterVerkehr], [.unbedingt]]), (11050,
      [[.mussInRuhe]]), (11050, [[.verzoegerungImFernverkehr], [.mussInRuhe]]), (11060, []), (11070, []), (11090,
      []), (11090, [[.ausschliesslichTankstellen]]), (11090, [[.lhBewilligung], [.erforderlich]]), (12010,
      [[.unbedingt], [.nichtAusserhalbMoeglich]]), (12020, []), (12020, [[.unbedingtZurAufrechterhaltung]]), (12030,
      []), (12030, [[.unbedingtZurAufrechterhaltung]]), (12040, []), (12040, [[.unbedingtZurAufrechterhaltung]]),
      (12050, [[.unumgaenglichFuerFunktionOderMontag]]), (12060, [[.unbedingt], [.nichtAusserhalbMoeglich]]),
      (13010, [[.erforderlich]]), (13020, [[.unbedingtesZeitausmass]]), (13020, [[.internationalerWerktag]]),
      (13030, [[.befugteStelle], [.unbedingtesZeitausmass]]), (13040, [[.unbedingt], [.nurGrenzuebertritt]]),
      (13050, [[.angefuehrterOrt]]), (13050, [[.ortLangegg]]), (13060, []), (13060, []), (13060, [[.betriebszeit]]),
      (13070, [[.unbedingt]]), (13080, [[.unbedingt], [.keineGewerblicheBetaetigung]]), (13090, [[.unbedingt]]),
      (13100, [[.unbedingt]]), (13110, [[.unbedingt]]), (13120, [[.unbedingt]]), (14010, [[.unbedingt]]), (14010,
      [[.unbedingt]]), (14020, [[.unbedingtNotwendigePersonen]]), (14020, []), (14030, []), (14030, [[.unbedingt]]),
      (14040, [[.unbedingt]]), (14040, [[.unbedingt]]), (15010, [[.unbedingt]]), (15020, []), (15030,
      [[.unbedingt]]), (15040, [[.dringend]]), (15050, []), (15060, [[.unaufschiebbar]]), (15070,
      [[.sonstVerderben]]), (15080, [[.unaufschiebbar]]), (15090, [[.nichtImRegelablaufMoeglich],
      [.nichtBisSamstag15]]), (15100, [[.unbedingt], [.bereitschaftsdienst]]), (15101, [[.unbedingt]]), (15110, []),
      (16010, [[.erforderlich]]), (16020, [[.unbedingt]]), (16030, [[.veranstaltungMitBestellungen]]), (16040,
      [[.unaufschiebbar]]), (16040, [[.nurZuBestimmterZeit]]), (16050, [[.notwendig], [.nichtAusserhalbMoeglich]]),
      (16060, [[.badOeffnungszeit]]), (16060, []), (16060, [[.angefuehrterOrt]]), (16070, []), (16070,
      [[.notwendig]]), (16080, [[.unbedingt]]), (16090, [[.auftragOderOeffentlichesInteresse],
      [.nurAmWochenendeMoeglich]]), (16090, [[.nichtBauwirtschaft], [.nurAmWochenendeMoeglich]]), (16100,
      [[.notdienst], [.unaufschiebbar], [.unvorhersehbar], [.kurzfristig]]), (16100, [[.notwendig]]), (16100,
      [[.unaufschiebbar]]), (16100, [[.unaufschiebbar], [.oeffentlichesInteresse]]), (16110,
      [[.nichtAusserhalbAusSicherheitOderVerkehr]]), (16120, [[.vonVerordnungFestgesetzt]]), (16130,
      [[.behoerdlichBewilligt], [.imBewilligtenZeitraum]]), (16130, [[.behoerdlichBewilligt],
      [.imBewilligtenZeitraum]]), (16140, [[.unaufschiebbar], [.voruebergehend], [.gesetzlicherAuftrag]]), (16140,
      [[.unaufschiebbar], [.voruebergehend], [.dringendAussergewoehnlich], [.nichtAusserhalbMoeglich,
      .unzumutbarZuVerschieben]]), (16150, []), (16150, [[.dringendImOeffentlichenInteresse]]), (16150,
      [[.dringendImOeffentlichenInteresse], [.unbedingt]]), (16150, []), (16150, []), (16160, [[.unbedingt]]),
      (16170, [[.gesetzlicheAufgabe]]), (16171, []), (16180, [[.unaufschiebbar]]), (16190,
      [[.internationalerWerktag]]), (16200, []), (16220, [[.erhoehtesAufkommen], [.einMitarbeiter]]), (16230,
      [[.erlaubteTaetigkeiten]]), (16240, [[.nichtAnWerktagen]]), (16241, [[.unbedingt], [.nichtAnWerktagen]]),
      (16250, []), (16260, [[.erforderlich], [.hotelOderWellness], [.nichtInBadErfasst]]), (16270, [[.unbedingt]]),
      (16280, [[.unbedingt]]), (16280, []), (16280, [[.nichtAusserhalbMoeglich]]), (16280,
      [[.richterAuftragOderBesondereUmstaende]]), (16290, [[.notwendig]]), (16290, []), (16300, [[.notwendig],
      [.hausdurchsuchungInRuhe]]), (16300, [[.notwendig], [.terminInRuhe]])] := by decide +kernel

set_option synthInstance.maxSize 1024 in
/-- **Satz (Zeitangaben):** Alle Fenster, Jahreszeiten, Uhrzeiten, Höchstzahlen und Schwellen dieses Moduls; Zeilen, die hier
    fehlen, haben keine. -/
theorem zeiten_dienste :
    (postenDienste.filter Posten.hatZeit).map Posten.zeit
      =
     [(11060, [{ tag := .samstag, von := 0, bis := 960, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (11070,
      [{ tag := .samstag, von := 0, bis := 1080, saison := none, hoechstens := none },
      { tag := .sonnFeiertag, von := 0, bis := 720, saison := some { vm := 4, vt := 1, bm := 9, bt := 30 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (11090,
      [{ tag := .samstagVorMontagsfeiertag, von := 0, bis := 1320, saison := none, hoechstens := none }], [], none,
      none, { jahr := 2019, monat := 4, tag := 16 }, none), (11090,
      [{ tag := .ersterDoppelfeiertag, von := 0, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (11090,
      [{ tag := .jeder, von := 0, bis := 1320, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (13020,
      [{ tag := .feiertag, von := 0, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (13050,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 5, vt := 1, bm := 9, bt := 30 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (13060,
      [{ tag := .samstag, von := 0, bis := 1080, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (14010,
      [{ tag := .samstag, von := 0, bis := 1140, saison := none, hoechstens := none },
      { tag := .sonnFeiertag, von := 600, bis := 1140, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (14040,
      [{ tag := .samstag, von := 0, bis := 1080, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (14040,
      [{ tag := .samstag, von := 0, bis := 1080, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2025, monat := 10, tag := 18 }, none), (15050,
      [{ tag := .waescherei, von := 0, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (16060,
      [{ tag := .samstag, von := 0, bis := 1200, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (16060,
      [{ tag := .sonnFeiertag, von := 480, bis := 780, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (16060,
      [{ tag := .samstag, von := 0, bis := 1200, saison := none, hoechstens := none },
      { tag := .sonnFeiertag, von := 480, bis := 780, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (16070,
      [{ tag := .samstag, von := 0, bis := 1140, saison := none, hoechstens := none },
      { tag := .sonnFeiertag, von := 0, bis := 1440, saison := none, hoechstens := some 15 }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (16080,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 1, vt := 1, bm := 6, bt := 30 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (16090,
      [{ tag := .wochenende, von := 0, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (16090,
      [{ tag := .wochenende, von := 0, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (16120,
      [{ tag := .wochenende, von := 0, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (16130,
      [{ tag := .samstag, von := 0, bis := 1440, saison := none, hoechstens := none },
      { tag := .sonntag, von := 0, bis := 1440, saison := none, hoechstens := some 2 }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (16130,
      [{ tag := .samstag, von := 0, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (16150,
      [{ tag := .samstag, von := 0, bis := 1140, saison := none, hoechstens := some 12 }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (16150,
      [{ tag := .sonnFeiertag, von := 0, bis := 1440, saison := none, hoechstens := some 8 }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (16180,
      [{ tag := .jahresabschlussTag, von := 0, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (16190,
      [{ tag := .feiertag, von := 0, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (16220,
      [{ tag := .wochenendeOderFeiertag, von := 0, bis := 1440, saison := none, hoechstens := none }], [], none,
      none, { jahr := 2019, monat := 4, tag := 16 }, none), (16240,
      [{ tag := .werktagsFeiertag, von := 0, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (16241,
      [{ tag := .wochenendeOderFeiertag, von := 0, bis := 1440, saison := none, hoechstens := none }], [], none,
      none, { jahr := 2025, monat := 10, tag := 18 }, none)] := by decide +kernel

/-- **Satz (Blockseminare):** Sonntags von 8 bis 16 Uhr, höchstens zwei je Semester und sechs im Jahr; für
    Privatuniversitäten seit 18. Oktober 2025. -/
theorem blockseminar_raender :
    ([(479, some 2, some 6), (480, some 2, some 6), (959, some 2, some 6), (960, some 2, some 6), (600, some 3, some 6),
      (600, some 2, some 7)].map (fun p => blockseminar false .ja .ja ⟨2027, 1, 3⟩ p.1 p.2.1 p.2.2)
      = [some .nein, some .ja, some .ja, some .nein, some .nein, some .nein])
    ∧ [(false, ⟨2025, 10, 12⟩), (true, ⟨2025, 10, 12⟩), (true, ⟨2025, 10, 19⟩)].map
        (fun p => blockseminar p.1 .ja .ja p.2 600 (some 1) (some 1)) = [some .ja, some .nein, some .ja]
    ∧ blockseminar false .nein .ja ⟨2027, 1, 3⟩ 600 (some 1) (some 1) = some .nein
    ∧ blockseminar false .ja .nein ⟨2027, 1, 3⟩ 600 (some 1) (some 1) = some .nein := by decide +kernel

/-- **Satz (Ziviltechniker und Expressgut):** Eine private Messung außerhalb der Bauwirtschaft braucht keinen öffentlichen
    Auftrag (lit b), Tätigkeiten nach lit a schon; Expressgut geht nur zu und von den Abgabestellen des Verkehrs. -/
theorem ziviltechniker_und_expressgut :
    [ziviltechniker, ziviltechnikerMessung].map (fun p => zulaessig p .ja
        (fun k => if k = .auftragOderOeffentlichesInteresse then .nein else .ja) none ⟨2027, 1, 3⟩ 600 none)
      = [some .nein, some .ja]
    ∧ zulaessig gueterExpress .ja (fun k => if k = .abgabestellenVerkehr then .nein else .ja) none ⟨2027, 1, 3⟩ 600 none
      = some .nein
    ∧ [spielbanken, ausspielungen, abdecker].map (fun p => zulaessig p .ja (fun _ => .nein) none ⟨2027, 1, 3⟩ 600 none)
      = [some .nein, some .nein, some .nein] := by decide +kernel

end AustrianLawLean.ARGV
