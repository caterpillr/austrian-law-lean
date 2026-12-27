import AustrianLawLean.ARGV.Zeitfenster

/-!
# Landwirtschaft, Bau, Zustelldienste, Konditoreien und Handel (ARG-VO, Anlage I, V, VIII Z 19 bis 21 und 27, XVII)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, Arbeitsruhegesetz-Verordnung (ARG-VO, Gesetzesnummer `10008556`):
Anlage 1 (`NOR40272174`). Die hier gerechneten Zeilen sind in der Fassung vom 16. April 2019 bis 17. Oktober 2025
(`NOR40213905`) gleich.

Zitate:
* **Anlage, Abschnitt I Z 2 lit c:** „in Betrieben der Bundesinnung der Gärtner und Blumenbinder die Betreuung der Kunden im Detailverkauf“, „bei Friedhöfen während der Öffnungszeiten und bei Krankenanstalten während der Besuchszeiten;“, „an sechs Sonn- oder Feiertagen im Jahr und an Samstagen, die vor folgenden Festtagen liegen, bis 17 Uhr: Neujahr, Valentinstag, Ostern, Muttertag, Pfingsten, Allerheiligen (zwei Samstage vorher), Adventsonntage, Weihnachten.“
* **Anlage, Abschnitt I Z 2 lit b:** „unaufschiebbare Arbeiten am lebenden Pflanzenmaterial, Fertigung von Gebinden und Dekorationen zwecks Belieferung von Veranstaltungen (insbesondere Hochzeiten, Firmungen, Bällen, Kongressen, Begräbnissen), sofern diese Tätigkeiten außerhalb der Wochenend- bzw. Feiertagsruhe nicht ausgeführt werden können;“
* **Anlage, Abschnitt VIII Z 27:** „Tätigkeiten einschließlich der Erzeugung, die zur Aufrechterhaltung des Betriebes und zur Betreuung der Gäste und Kunden (Endverbraucher) erforderlich sind.“
* **Anlage, Abschnitt XVII Z 1a:** „an Samstagen bis 20.00 Uhr.“
* **Anlage, Abschnitt XVII Z 2:** „Der Verkauf und alle damit im Zusammenhang stehenden Tätigkeiten zur Betreuung der Kunden“
* **Anlage, Abschnitt XVII Z 4:** „An Sonntagen in der Zeit vom 12. bis 24. Dezember zwischen 8 und 20 Uhr und den vorhergehenden Samstagen bis 20 Uhr.“
* **Anlage, Abschnitt XVII Z 6:** „Überstellungsfahrten mit Kraftfahrzeugen an Samstagen bis 18 Uhr.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Die Rechtsprechung zur Auslegung der Anlage (Aufzählung teils abschließend, teils beispielhaft) steht in `ARGV.Grundregel`.
Zum Andenkenladen (XVII Z 2 lit k) sagt **RS0051833** (`ECLI:AT:OGH0002:1991:RS0051833`): »Entscheidend für die Beurteilung
eines Geschäftes als Andenkenladen ist daher das Bedürfnis des reisenden Publikums, beim Besuch einer bestimmten
Sehenswürdigkeit etwas zur Erinnerung zu kaufen, was sich auf den besuchten Ort bezieht.«

Der VwGH folgt dem (25. August 2015, Ra 2015/11/0056, `ECLI:AT:VWGH:2015:RA2015110056.L01`): »entscheidend für die
Beurteilung eines Geschäftes als Andenkenladen iSd Pkt. XVII ARGV 1984 das Bedürfnis des reisenden Publikums ist, beim Besuch
einer bestimmten Sehenswürdigkeit etwas zur Erinnerung zu kaufen«

Zum Verkauf im Theater (XVII Z 2 lit a) **RS0051819** (`ECLI:AT:OGH0002:1991:RS0051819`): »den Besuchern dürfen vielmehr auch
andere Waren angeboten werden, die mit der betreffenden künstlerische Einrichtung in einem engen Sachbezug stehen.«

Zum Blumenverkauf an Friedhöfen und Krankenanstalten (I Z 2 lit c Sublit aa):

* **RS0051699** (`ECLI:AT:OGH0002:1987:RS0051699`): »Der offenkundige Zweck der Bestimmung des Ausnahmekataloges zur
  ARG - VO (Pkt I Z 2 lit c/aa) liegt darin, all denen einen Friedhof während der Öffnungszeiten oder eine Krankenanstalt
  während der Besuchszeiten aufsuchen wollen, die Möglichkeit zu verschaffen, unmittelbar vor dem Besuch Blumen zu kaufen«
* **RS0051696** (`ECLI:AT:OGH0002:1994:RS0051696`): »Der Begriff "Friedhof" im Punkt I Z 2 lit c der Anlagen zur ARG VO ist
  ein Rechtsbegriff«
* **RS0051744** (`ECLI:AT:OGH0002:1991:RS0051744`): »kann einer zweckorientierten Auslegung dieser Ausnahmevorschrift nicht
  mit dem Argument begegnet werden, der Regelungszweck des ARG gebiete eine einschränkende Auslegung der
  Ausnahmebestimmungen«
* **RS0051761** (`ECLI:AT:OGH0002:1991:RS0051761`): »alle Besuchszeiten zu verstehen, die auf einer generellen Regelung der
  Krankenanstalt beruhen«

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Christbaumverkauf: welche Samstage. XVII Z 4 nennt ‚An Sonntagen in der Zeit vom 12. bis 24. Dezember‘ und ‚den vorhergehenden Samstagen‘. Ob der Samstag
  selbst in dieser Zeit liegen muss oder nur der Sonntag danach, sagt der Text nicht: Am 11. Dezember (der 12. ein Sonntag)
  und am 24. Dezember (der 25. ein Sonntag) antwortet das Modell `offen`.
* Blumen: ‚bis 17 Uhr‘. I Z 2 lit c Sublit bb nennt sechs Sonn- oder Feiertage und Samstage vor Festtagen, dann ‚bis 17 Uhr‘. Ob die Uhrzeit auch
  die sechs Sonn- oder Feiertage begrenzt, ist offen: Für diese Tage ab 17 Uhr antwortet das Modell `offen`.

## Befunde

* **Blumen am Muttertag (`blumen_muttertag_zaehlt_als_sonntag`):** Der Muttertag ist ein Sonntag; er zählt als einer der sechs
  Sonn- oder Feiertage, nicht als Tag vor dem Festtag. Am Samstag davor geht es bis 17 Uhr.
* **Inventur nie am Sonntag (`inventur_nie_sonntag`):** Die Inventurzeile nennt nur Samstage bis 20 Uhr.
* **Christbäume (`christbaum_raender`):** Sonntag 12. bis 24. Dezember von 8 bis 20 Uhr; am Samstag 11. Dezember 2027
  bleibt es offen.
* **Waren im Theater (`sonntagsverkauf_nur_sonn_und_feiertag`):** Verkauft werden dürfen dort nur Waren mit engem
  Sachbezug zur Vorstellung.

## Annahmen

* Die Bedingungen (unaufschiebbar, unbedingt notwendig und so fort) sind Angaben des Aufrufers; ohne Angabe bleiben sie offen.
* Samstag und Feiertag am selben Tag: Ob ein Zeitraum ‚an Samstagen‘ dann gilt, bleibt offen.

## Nicht modelliert

* XVII Z 2 regelt nur, wer arbeiten darf; ob das Geschäft offen haben darf, sagen das Öffnungszeitengesetz (`OeZG.Offenhaltezeiten`)
  und die Verordnungen der Landeshauptleute, die hier nicht gerechnet werden.
* @nicht-modelliert anl1/z2/satz1: In Abschnitt I Z 2 ist der Satz die Überschrift ‚Blumen und Pflanzen‘; gerechnet werden
  die lit a bis c.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Anlage I, V, VIII Z 19 bis 21 und 27, XVII ARG-VO; OGH RS0051833, RS0051819, RS0051699, RS0051696, RS0051744, RS0051761, VwGH Ra 2015/11/0056 | `blumen_muttertag_zaehlt_als_sonntag`, `inventur_nie_sonntag`, `christbaum_raender`, `sonntagsverkauf_nur_sonn_und_feiertag`

set_option autoImplicit false

namespace AustrianLawLean.ARGV

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-! ## Abschnitt I: Urproduktion -/

/-- I Z 1: Bergbau, lit a. @key anl1/z1/lita -/
def bergbauOhneUnterbrechung : Posten := { abschnitt := 1, code := 10, lits := [10], forderungen := [[.keineUnterbrechung]] }
/-- I Z 1 lit b. @key anl1/z1/litb -/
def bergbauBeiBetriebsruhe : Posten := { abschnitt := 1, code := 10, lits := [20], forderungen := [[.nurBeiBetriebsruhe]] }
/-- I Z 1 lit c. @key anl1/z1/litc, anl1/z1/satz1 -/
def bergbauSchutz : Posten := { abschnitt := 1, code := 10, lits := [30], forderungen := [[.schutzOderBestand], [.unaufschiebbar]] }

/-- I Z 2 lit a: notwendige Pflege. @key anl1/z2/lita -/
def blumenPflege : Posten := { abschnitt := 1, code := 20, lits := [10], forderungen := [[.notwendig]] }
/-- I Z 2 lit b: unaufschiebbare Arbeiten am lebenden Pflanzenmaterial. @key anl1/z2/litb -/
def blumenLebendesMaterial : Posten :=
  { abschnitt := 1, code := 20, lits := [20], forderungen := [[.unaufschiebbar], [.nichtAusserhalbMoeglich]] }
/-- I Z 2 lit b: Gebinde und Dekorationen für Veranstaltungen. @key anl1/z2/litb -/
def blumenGebinde : Posten := { abschnitt := 1, code := 20, lits := [20], forderungen := [[.nichtAusserhalbMoeglich]] }
/-- I Z 2 lit c Sublit aa: Verkauf bei Friedhöfen und Krankenanstalten. @key anl1/z2/litc/litaa, anl1/z2/litc/satz1 -/
def blumenFriedhofKrankenhaus : Posten :=
  { abschnitt := 1, code := 20, lits := [31], forderungen := [[.gaertnerInnung], [.friedhofOderKrankenhausZeiten]] }
/-- I Z 2 lit c Sublit bb: sechs Sonn- oder Feiertage und Samstage vor Festtagen. @key anl1/z2/litc/litbb -/
def blumenFesttage : Posten :=
  { abschnitt := 1, code := 20, lits := [32],
    fenster := [{ tag := .festSamstag, bis := 17 * 60 }, { tag := .sonnFeiertag, bis := 17 * 60, hoechstens := some 6 }],
    zweifel := [{ tag := .sonnFeiertag, von := 17 * 60, hoechstens := some 6 }],
    forderungen := [[.gaertnerInnung]] }

/-- I Z 3: Klenganstalten, 1. Oktober bis 30. April. @key anl1/z3/satz1, anl1/z3/satz2 -/
def klenganstalt : Posten := { abschnitt := 1, code := 30, fenster := [{ tag := .jeder, saison := some ⟨10, 1, 4, 30⟩ }] }
/-- I Z 4: Hopfendarren, 1. August bis 30. November. @key anl1/z4/satz1, anl1/z4/satz2 -/
def hopfendarre : Posten := { abschnitt := 1, code := 40, fenster := [{ tag := .jeder, saison := some ⟨8, 1, 11, 30⟩ }] }
/-- I Z 5: Anbau von Feldfrüchten in der Anbauzeit an Samstagen bis 18 Uhr. @key anl1/z5/satz1 -/
def anbau : Posten :=
  { abschnitt := 1, code := 50, fenster := [{ tag := .samstag, bis := 18 * 60 }], forderungen := [[.inAnbauzeit]] }
/-- I Z 6: Erntearbeiten. @key anl1/z6/satz1 -/
def ernte : Posten := { abschnitt := 1, code := 60, forderungen := [[.verderblichkeitUndWitterung]] }
/-- I Z 7: Forstaufsicht, Forst-, Jagd- und Fischereibetriebs- und -schutzdienst. @key anl1/z7/satz1 -/
def forstaufsicht : Posten := { abschnitt := 1, code := 70, forderungen := [[.unbedingt]] }
/-- I Z 8: Forstarbeiten auf Truppenübungsplätzen. @key anl1/z8 -/
def forstUebungsplatz : Posten :=
  { abschnitt := 1, code := 80, fenster := [{ tag := .samstag, bis := 18 * 60 }],
    forderungen := [[.bundesForst], [.nichtWaehrendWoche]] }

/-! ## Abschnitt V: Bauwirtschaft -/

/-- V Z 1: Vermessungen. @key anl1/z1/satz1 -/
def vermessungen : Posten := { abschnitt := 5, code := 10, forderungen := [[.nurInRuheEinwandfrei]] }
/-- V Z 2 lit a, b, d, e: Bauarbeiten im öffentlichen Interesse (Verkehrswege, gefährliche Böden, Stollen und Tunnel,
    Wasserbauten). @key anl1/z2/lita, anl1/z2/litb, anl1/z2/litd, anl1/z2/lite, anl1/z2/s1 -/
def bauOeffentlich : Posten :=
  { abschnitt := 5, code := 20, lits := [10, 20, 40, 50], forderungen := [[.oeffentlichesInteresse], [.sicherheitOderBautechnik]] }
/-- V Z 2 lit c: Betonierungen mit mehr als 152 Stunden. @key anl1/z2/litc -/
def bauBetonieren : Posten :=
  { abschnitt := 5, code := 20, lits := [30], forderungen := [[.oeffentlichesInteresse], [.sicherheitOderBautechnik]], mehrAls := some 152 }
/-- V Z 2 lit f: Einbauten und Montagen auf Kraftwerksbaustellen. @key anl1/z2/litf -/
def bauKraftwerk : Posten :=
  { abschnitt := 5, code := 20, lits := [60], forderungen := [[.oeffentlichesInteresse], [.nurWaehrendBauarbeiten]] }
/-- V Z 3: Transportbeton. @key anl1/z3/satz1 -/
def transportbeton : Posten := { abschnitt := 5, code := 30, forderungen := [[.erlaubtesBauvorhaben]] }
/-- V Z 4: Gleitbauarbeiten mit mehr als 152 Stunden. @key anl1/z4/satz1 -/
def gleitbau : Posten :=
  { abschnitt := 5, code := 40, forderungen := [[.bautechnischKontinuierlich]], mehrAls := some 152 }

/-! ## Abschnitt VIII Z 19 bis 21 und 27: Zustelldienste und Konditoreien -/

/-- VIII Z 19: Getränke in Ausflugsgebiete und zu Bädern, 15. Mai bis 31. August. @key anl1/z19 -/
def getraenkeAusflug : Posten :=
  { abschnitt := 8, code := 190, fenster := [{ tag := .jeder, saison := some ⟨5, 15, 8, 31⟩ }],
    forderungen := [[.ausflugsgebietOderBad]] }
/-- VIII Z 19: Getränke zu behördlich genehmigten Veranstaltungen. @key anl1/z19 -/
def getraenkeVeranstaltung : Posten := { abschnitt := 8, code := 190, forderungen := [[.genehmigteVeranstaltung]] }
/-- VIII Z 20: Speiseeis, 1. Mai bis 30. September. @key anl1/z20 -/
def speiseeisZustellung : Posten :=
  { abschnitt := 8, code := 200, fenster := [{ tag := .jeder, saison := some ⟨5, 1, 9, 30⟩ }],
    forderungen := [[.ausflugsgebietOderBad]] }
/-- VIII Z 20: Speiseeis in den Schulferien. @key anl1/z20 -/
def speiseeisFerien : Posten := { abschnitt := 8, code := 200, forderungen := [[.ausflugsgebietOderBad], [.schulferien]] }
/-- VIII Z 20: Speiseeis zu behördlich genehmigten Veranstaltungen. @key anl1/z20 -/
def speiseeisVeranstaltung : Posten := { abschnitt := 8, code := 200, forderungen := [[.genehmigteVeranstaltung]] }
/-- VIII Z 21 lit a. @key anl1/z21/lita, anl1/z21/satz1 -/
def tiefkuehlVeranstaltung : Posten := { abschnitt := 8, code := 210, lits := [10], forderungen := [[.genehmigteVeranstaltung]] }
/-- VIII Z 21 lit b: Fremdenverkehrsbetriebe am Samstagnachmittag, Mai bis September. @key anl1/z21/litb -/
def tiefkuehlSaison : Posten :=
  { abschnitt := 8, code := 210, lits := [20], fenster := [{ tag := .samstag, von := 12 * 60, saison := some ⟨5, 1, 9, 30⟩ }],
    forderungen := [[.fremdenverkehrsbetrieb]] }
/-- VIII Z 21 lit b in den Schulferien: am Samstagnachmittag; sonst sagt der Satz nicht klar, ob er auch gilt.
    @key anl1/z21/litb -/
def tiefkuehlFerien : Posten :=
  { abschnitt := 8, code := 210, lits := [20], fenster := [{ tag := .samstag, von := 12 * 60 }], zweifel := [{ tag := .jeder }],
    forderungen := [[.fremdenverkehrsbetrieb], [.schulferien]] }
/-- VIII Z 27: Konditoren und Speiseeiserzeuger. @key anl1/z27 -/
def konditorei : Posten := { abschnitt := 8, code := 270, forderungen := [[.erforderlich]] }

/-! ## Abschnitt XVII: Handel -/

/-- XVII Z 1a lit a: Inventur zum Jahresende. @key anl1/z1a/lita, anl1/z1a/satz1 -/
def inventurJahresende : Posten :=
  { abschnitt := 17, code := 11, lits := [10], fenster := [{ tag := .samstag, bis := 20 * 60 }], forderungen := [[.jahresendInventur]] }
/-- XVII Z 1a lit b: Übergabe- oder Übernahmeinventur einmal im Jahr. @key anl1/z1a/litb -/
def inventurUebergabe : Posten :=
  { abschnitt := 17, code := 11, lits := [20], fenster := [{ tag := .samstag, bis := 20 * 60 }], forderungen := [[.einmalImJahr]] }
/-- XVII Z 1a lit c: Inventur auf behördliche Anordnung. @key anl1/z1a/litc -/
def inventurBehoerde : Posten :=
  { abschnitt := 17, code := 11, lits := [30], fenster := [{ tag := .samstag, bis := 20 * 60 }], forderungen := [[.behoerdlicheAnordnung]] }
/-- XVII Z 1a lit d: Inventur nach außergewöhnlichen Ereignissen. @key anl1/z1a/litd -/
def inventurEreignis : Posten :=
  { abschnitt := 17, code := 11, lits := [40], fenster := [{ tag := .samstag, bis := 20 * 60 }], forderungen := [[.unmittelbarNachEreignis]] }

/-- Die Orte, an denen XVII Z 2 den Verkauf zulässt (lit a bis m). -/
inductive Verkaufsort where
  | theater | kino | konzert | kongress | museum | bad | sportFreizeitCamping | krankenanstalt | seilbahn
  | devotionalienWallfahrtsort | andenkenSuesswaren | trafik | umherziehen
  deriving DecidableEq, Repr

/-- Der Buchstabe des Ortes in XVII Z 2 (a = 10, …, m = 130). -/
def Verkaufsort.lit : Verkaufsort → Nat
  | .theater => 10 | .kino => 20 | .konzert => 30 | .kongress => 40 | .museum => 50 | .bad => 60
  | .sportFreizeitCamping => 70 | .krankenanstalt => 80 | .seilbahn => 90 | .devotionalienWallfahrtsort => 100
  | .andenkenSuesswaren => 110 | .trafik => 120 | .umherziehen => 130

/-- Alle Orte in der Reihenfolge der Buchstaben. -/
def Verkaufsort.alle : List Verkaufsort :=
  [.theater, .kino, .konzert, .kongress, .museum, .bad, .sportFreizeitCamping, .krankenanstalt, .seilbahn,
   .devotionalienWallfahrtsort, .andenkenSuesswaren, .trafik, .umherziehen]

/-- XVII Z 2: Verkauf und Kundenbetreuung an Sonn- und Feiertagen am Ort `o`. Für die Trafik nur, soweit beim
    Inkrafttreten des ARG Verschleißzeiten in der Ruhe festgelegt waren. Im Theater (lit a) nur Waren mit engem
    Sachbezug zur Vorstellung (OGH RS0051819).
    @key anl1/z2/satz1, anl1/z2/lita, anl1/z2/litb, anl1/z2/litc, anl1/z2/litd, anl1/z2/lite, anl1/z2/litf, anl1/z2/litg, anl1/z2/lith, anl1/z2/liti, anl1/z2/litj, anl1/z2/litk, anl1/z2/litl, anl1/z2/litm -/
def sonntagsverkauf (o : Verkaufsort) : Posten :=
  { abschnitt := 17, code := 20, lits := [o.lit], fenster := [{ tag := .sonnFeiertag }],
    forderungen := match o with | .trafik => [[.verschleisszeitSeit1983]] | .theater => [[.sachbezug]] | _ => [] }

/-- XVII Z 3: Blumengroßhandel. @key anl1/z3/satz1 -/
def blumengrosshandel : Posten := { abschnitt := 17, code := 30, forderungen := [[.unbedingt], [.gegenVerderb]] }
/-- XVII Z 4: Christbaumverkauf. @key anl1/z4/satz1 -/
def christbaum : Posten :=
  { abschnitt := 17, code := 40,
    fenster := [{ tag := .christbaumSonntag, von := 8 * 60, bis := 20 * 60 }, { tag := .christbaumSamstag, bis := 20 * 60 }] }
/-- XVII Z 5 lit a: Obst und Gemüse manipulieren. @key anl1/z5/lita, anl1/z5/satz1 -/
def obstGemuese : Posten := { abschnitt := 17, code := 50, lits := [10] }
/-- XVII Z 5 lit b: sonstige rasch verderbliche Lebensmittel. @key anl1/z5/litb -/
def lebensmittelVerderb : Posten := { abschnitt := 17, code := 50, lits := [20], forderungen := [[.unbedingt], [.gegenVerderb]] }
/-- XVII Z 6: Überstellungsfahrten an Samstagen bis 18 Uhr. @key anl1/z6/satz1 -/
def kfzUeberstellung : Posten := { abschnitt := 17, code := 60, fenster := [{ tag := .samstag, bis := 18 * 60 }] }
/-- XVII Z 7: Mineralölgroßhandel im Zusammenhang mit XI Z 9. @key anl1/z7/satz1 -/
def mineraloelgrosshandel : Posten :=
  { abschnitt := 17, code := 70, forderungen := [[.unbedingt], [.zusammenhangMitZustelldienst]] }
/-- XVII Z 8: Verkauf auf Antiquitätenmessen. @key anl1/z8 -/
def antiquitaetenmesse : Posten := { abschnitt := 17, code := 80, forderungen := [[.antiquitaetenmesse]] }
/-- XVII Z 9: Vorführung schwer transportierbarer Großmaschinen. @key anl1/z9/satz1 -/
def grossmaschinen : Posten := { abschnitt := 17, code := 90, forderungen := [[.werksgelaendeUndMesse]] }

/-- Alle gerechneten Zeilen dieses Moduls. -/
def postenHandel : List Posten :=
  [bergbauOhneUnterbrechung, bergbauBeiBetriebsruhe, bergbauSchutz, blumenPflege, blumenLebendesMaterial, blumenGebinde,
   blumenFriedhofKrankenhaus, blumenFesttage, klenganstalt, hopfendarre, anbau, ernte, forstaufsicht, forstUebungsplatz,
   vermessungen, bauOeffentlich, bauBetonieren, bauKraftwerk, transportbeton, gleitbau, getraenkeAusflug,
   getraenkeVeranstaltung, speiseeisZustellung, speiseeisFerien, speiseeisVeranstaltung, tiefkuehlVeranstaltung,
   tiefkuehlSaison, tiefkuehlFerien, konditorei, inventurJahresende, inventurUebergabe, inventurBehoerde, inventurEreignis] ++
  Verkaufsort.alle.map sonntagsverkauf ++
  [blumengrosshandel, christbaum, obstGemuese, lebensmittelVerderb,
   kfzUeberstellung, mineraloelgrosshandel, antiquitaetenmesse, grossmaschinen]

/-- **Satz (Muttertag):** Am Sonntag, 9. Mai 2027 (Muttertag), zählt der Verkauf als einer der sechs Sonn- oder Feiertage:
    als sechster ja, als siebenter nein; am Samstag davor bis 17 Uhr ja, um 17 Uhr nein. -/
theorem blumen_muttertag_zaehlt_als_sonntag :
    ((zulaessig blumenFesttage .ja (fun _ => .ja) none ⟨2027, 5, 9⟩ 600 (some 6),
      zulaessig blumenFesttage .ja (fun _ => .ja) none ⟨2027, 5, 9⟩ 600 (some 7)),
     (zulaessig blumenFesttage .ja (fun _ => .ja) none ⟨2027, 5, 8⟩ (17 * 60 - 1) none,
      zulaessig blumenFesttage .ja (fun _ => .ja) none ⟨2027, 5, 8⟩ (17 * 60) none))
      = ((some .ja, some .nein), (some .ja, some .nein)) := by decide

/-- **Satz (Inventur):** Am Sonntag erlaubt keine der vier Inventurzeilen die Arbeit, auch wenn alle Bedingungen vorliegen. -/
theorem inventur_nie_sonntag :
    ([inventurJahresende, inventurUebergabe, inventurBehoerde, inventurEreignis].map
      (fun p => zulaessig p .ja (fun _ => .ja) none ⟨2027, 1, 3⟩ 600 none)) = [some .nein, some .nein, some .nein, some .nein]
      ∧ zulaessig inventurJahresende .ja (fun _ => .ja) none ⟨2027, 1, 2⟩ (20 * 60 - 1) none = some .ja
      ∧ zulaessig inventurJahresende .ja (fun _ => .ja) none ⟨2027, 1, 2⟩ (20 * 60) none = some .nein := by decide

/-- **Satz (Christbaumverkauf):** 2027 ist der 12. Dezember ein Sonntag: von 8 bis 20 Uhr ja, davor und danach nein. Am
    Samstag 11. bleibt es offen (er liegt vor der Zeit), am 18. ja, am 26. Dezember und am 4. nein. -/
theorem christbaum_raender :
    ((zulaessig christbaum .ja (fun _ => .ja) none ⟨2027, 12, 12⟩ (8 * 60) none,
      zulaessig christbaum .ja (fun _ => .ja) none ⟨2027, 12, 12⟩ (8 * 60 - 1) none,
      zulaessig christbaum .ja (fun _ => .ja) none ⟨2027, 12, 12⟩ (20 * 60) none),
     (zulaessig christbaum .ja (fun _ => .ja) none ⟨2027, 12, 11⟩ (20 * 60 - 1) none,
      zulaessig christbaum .ja (fun _ => .ja) none ⟨2027, 12, 26⟩ 600 none,
      zulaessig christbaum .ja (fun _ => .ja) none ⟨2027, 12, 4⟩ 600 none),
      zulaessig christbaum .ja (fun _ => .ja) none ⟨2027, 12, 18⟩ (20 * 60 - 1) none)
      = ((some .ja, some .nein, some .nein), (some .offen, some .nein, some .nein), some .ja) := by decide +kernel

/-- **Satz (Buchstaben der Verkaufsorte):** Die dreizehn Orte tragen der Reihe nach die Buchstaben a bis m. -/
theorem verkaufsorte_buchstaben :
    Verkaufsort.alle.map Verkaufsort.lit = [10, 20, 30, 40, 50, 60, 70, 80, 90, 100, 110, 120, 130] := by decide

/-- **Satz (Sonntagsverkauf):** Der Verkauf im Museum ist an Sonn- und Feiertagen erfasst, an einem gewöhnlichen Samstag
    nicht; die Trafik braucht die alte Verschleißzeit, im Theater braucht es den Sachbezug. -/
theorem sonntagsverkauf_nur_sonn_und_feiertag :
    (zulaessig (sonntagsverkauf .museum) .ja (fun _ => .nein) none ⟨2027, 1, 3⟩ 600 none,
     zulaessig (sonntagsverkauf .museum) .ja (fun _ => .nein) none ⟨2027, 1, 2⟩ 600 none,
     zulaessig (sonntagsverkauf .trafik) .ja (fun _ => .nein) none ⟨2027, 1, 3⟩ 600 none,
     zulaessig (sonntagsverkauf .trafik) .ja (fun _ => .offen) none ⟨2027, 1, 3⟩ 600 none,
     zulaessig (sonntagsverkauf .theater) .ja (fun _ => .nein) none ⟨2027, 1, 3⟩ 600 none,
     zulaessig (sonntagsverkauf .theater) .ja (fun _ => .ja) none ⟨2027, 1, 3⟩ 600 none)
      = (some .ja, some .nein, some .nein, some .offen, some .nein, some .ja) := by decide

/-- **Satz (Zeilen und Bedingungen):** Jede gerechnete Zeile dieses Moduls mit Abschnitt, Ziffer und ihren Bedingungen
    (außen müssen alle vorliegen, innen genügt eine). Die Tabelle hält die Kodierung fest; dass sie zum Text passt,
    prüft sie nicht. -/
theorem zeilen_handel :
    postenHandel.map Posten.zeile
      =
     [(1010, [[.keineUnterbrechung]]), (1010, [[.nurBeiBetriebsruhe]]), (1010, [[.schutzOderBestand],
      [.unaufschiebbar]]), (1020, [[.notwendig]]), (1020, [[.unaufschiebbar], [.nichtAusserhalbMoeglich]]), (1020,
      [[.nichtAusserhalbMoeglich]]), (1020, [[.gaertnerInnung], [.friedhofOderKrankenhausZeiten]]), (1020,
      [[.gaertnerInnung]]), (1030, []), (1040, []), (1050, [[.inAnbauzeit]]), (1060,
      [[.verderblichkeitUndWitterung]]), (1070, [[.unbedingt]]), (1080, [[.bundesForst], [.nichtWaehrendWoche]]),
      (5010, [[.nurInRuheEinwandfrei]]), (5020, [[.oeffentlichesInteresse], [.sicherheitOderBautechnik]]), (5020,
      [[.oeffentlichesInteresse], [.sicherheitOderBautechnik]]), (5020, [[.oeffentlichesInteresse],
      [.nurWaehrendBauarbeiten]]), (5030, [[.erlaubtesBauvorhaben]]), (5040, [[.bautechnischKontinuierlich]]),
      (8190, [[.ausflugsgebietOderBad]]), (8190, [[.genehmigteVeranstaltung]]), (8200, [[.ausflugsgebietOderBad]]),
      (8200, [[.ausflugsgebietOderBad], [.schulferien]]), (8200, [[.genehmigteVeranstaltung]]), (8210,
      [[.genehmigteVeranstaltung]]), (8210, [[.fremdenverkehrsbetrieb]]), (8210, [[.fremdenverkehrsbetrieb],
      [.schulferien]]), (8270, [[.erforderlich]]), (17011, [[.jahresendInventur]]), (17011, [[.einmalImJahr]]),
      (17011, [[.behoerdlicheAnordnung]]), (17011, [[.unmittelbarNachEreignis]]), (17020, [[.sachbezug]]), (17020,
      []), (17020, []), (17020, []), (17020, []), (17020, []), (17020, []), (17020, []), (17020, []), (17020, []),
      (17020, []), (17020, [[.verschleisszeitSeit1983]]), (17020, []), (17030, [[.unbedingt], [.gegenVerderb]]),
      (17040, []), (17050, []), (17050, [[.unbedingt], [.gegenVerderb]]), (17060, []), (17070, [[.unbedingt],
      [.zusammenhangMitZustelldienst]]), (17080, [[.antiquitaetenmesse]]), (17090, [[.werksgelaendeUndMesse]])] := by decide +kernel

set_option synthInstance.maxSize 1024 in
/-- **Satz (Zeitangaben):** Alle Fenster, Jahreszeiten, Uhrzeiten, Höchstzahlen und Schwellen dieses Moduls; Zeilen, die hier
    fehlen, haben keine. -/
theorem zeiten_handel :
    (postenHandel.filter Posten.hatZeit).map Posten.zeit
      =
     [(1020, [{ tag := .festSamstag, von := 0, bis := 1020, saison := none, hoechstens := none },
      { tag := .sonnFeiertag, von := 0, bis := 1020, saison := none, hoechstens := some 6 }],
      [{ tag := .sonnFeiertag, von := 1020, bis := 1440, saison := none, hoechstens := some 6 }], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (1030,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 10, vt := 1, bm := 4, bt := 30 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (1040,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 8, vt := 1, bm := 11, bt := 30 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (1050,
      [{ tag := .samstag, von := 0, bis := 1080, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (1080,
      [{ tag := .samstag, von := 0, bis := 1080, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (5020, [], [], some 152, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (5040, [], [], some 152, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (8190,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 5, vt := 15, bm := 8, bt := 31 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (8200,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 5, vt := 1, bm := 9, bt := 30 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (8210,
      [{ tag := .samstag, von := 720, bis := 1440, saison := some { vm := 5, vt := 1, bm := 9, bt := 30 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (8210,
      [{ tag := .samstag, von := 720, bis := 1440, saison := none, hoechstens := none }],
      [{ tag := .jeder, von := 0, bis := 1440, saison := none, hoechstens := none }], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (17011,
      [{ tag := .samstag, von := 0, bis := 1200, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (17011,
      [{ tag := .samstag, von := 0, bis := 1200, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (17011,
      [{ tag := .samstag, von := 0, bis := 1200, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (17011,
      [{ tag := .samstag, von := 0, bis := 1200, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (17020,
      [{ tag := .sonnFeiertag, von := 0, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (17020,
      [{ tag := .sonnFeiertag, von := 0, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (17020,
      [{ tag := .sonnFeiertag, von := 0, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (17020,
      [{ tag := .sonnFeiertag, von := 0, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (17020,
      [{ tag := .sonnFeiertag, von := 0, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (17020,
      [{ tag := .sonnFeiertag, von := 0, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (17020,
      [{ tag := .sonnFeiertag, von := 0, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (17020,
      [{ tag := .sonnFeiertag, von := 0, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (17020,
      [{ tag := .sonnFeiertag, von := 0, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (17020,
      [{ tag := .sonnFeiertag, von := 0, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (17020,
      [{ tag := .sonnFeiertag, von := 0, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (17020,
      [{ tag := .sonnFeiertag, von := 0, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (17020,
      [{ tag := .sonnFeiertag, von := 0, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (17040,
      [{ tag := .christbaumSonntag, von := 480, bis := 1200, saison := none, hoechstens := none },
      { tag := .christbaumSamstag, von := 0, bis := 1200, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (17060,
      [{ tag := .samstag, von := 0, bis := 1080, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none)] := by decide +kernel

end AustrianLawLean.ARGV
