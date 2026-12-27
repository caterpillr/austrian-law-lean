import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.ARG.Wochenruhe
import AustrianLawLean.AZG.Geltungsbereich1
import AustrianLawLean.Grundlagen.Wertung

/-!
# Arbeitsruhegesetz: Wer ist erfasst, und was heißt Ruhezeit? (§§ 1, 2 ARG)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0, Arbeitsruhegesetz (ARG, Gesetzesnummer `10008541`): § 1 (`NOR40243255`),
§ 2 (`NOR40115229`). Zum Vergleich gelesen: § 1 in der Fassung vom 31. August 2018; dort lautete Z 5 ‚leitende Angestellte, denen maßgebliche
Führungsaufgaben selbstverantwortlich übertragen sind‘ und Z 3 war aufgehoben (BGBl. I Nr. 159/2004, ab 1. Jänner 2005). Die neuen Z 3 und
5 gelten ab 1. September 2018 (§ 33a Abs 27), Z 8 ab 1. Jänner 2011 (§ 33a Abs 17). Für frühere Tage antwortet das Modell zu diesen Ziffern
mit `offen`, soweit es die damalige Fassung nicht gelesen hat.

Zitate:
* **§ 1 ARG:**
  * § 1 Abs 1: „Dieses Bundesgesetz gilt für Arbeitnehmer aller Art, soweit im folgenden nicht anderes bestimmt wird.“
  * § 1 Abs 2 Satz 1: „Ausgenommen sind:“
  * § 1 Abs 2 Z 1 Satz 1: „Arbeitnehmer, die in einem Arbeitsverhältnis zu einer Gebietskörperschaft oder zu einem Gemeindeverband stehen, soweit sie nicht“
  * § 1 Abs 2 Z 1 lit a: „in Betrieben eines Landes, einer Gemeinde oder eines Gemeindeverbandes beschäftigt sind,“
  * § 1 Abs 2 Z 1 lit b: „in Betrieben des Bundes beschäftigt sind;“
  * § 1 Abs 2 Z 2: „Arbeitnehmer von Kraftfahrlinienunternehmungen im Sinne des Kraftfahrliniengesetzes (KfLG), BGBl. I Nr. 203/1999, soweit für diese Arbeitnehmer zwingende dienstrechtliche Vorschriften über die wöchentliche Ruhezeit gelten;“
  * § 1 Abs 2 Z 3 Satz 1: „nahe Angehörige der Arbeitgeberin bzw. des Arbeitgebers (Eltern, volljährige Kinder, im gemeinsamen Haushalt lebende Ehegattin oder Ehegatte, eingetragene Partnerin oder Partner, sowie Lebensgefährtin oder Lebensgefährte, wenn seit mindestens drei Jahren ein gemeinsamer Haushalt besteht), deren gesamte Arbeitszeit auf Grund der besonderen Merkmale der Tätigkeit“
  * § 1 Abs 2 Z 3 lit a: „nicht gemessen oder im Voraus festgelegt wird, oder“
  * § 1 Abs 2 Z 3 lit b: „von diesen Arbeitnehmerinnen bzw. Arbeitnehmern hinsichtlich Lage und Dauer selbst festgelegt werden kann;“
  * § 1 Abs 2 Z 4: „Lehr- und Erziehungskräfte an Unterrichts- und Erziehungsanstalten, soweit sie nicht bereits unter Z 1 fallen;“
  * § 1 Abs 2 Z 5 Satz 1: „leitende Angestellte oder sonstige Arbeitnehmerinnen und Arbeitnehmer, denen maßgebliche selbständige Entscheidungsbefugnis übertragen ist und deren gesamte Arbeitszeit auf Grund der besonderen Merkmale der Tätigkeit“
  * § 1 Abs 2 Z 5 lit a: „nicht gemessen oder im Voraus festgelegt wird, oder“
  * § 1 Abs 2 Z 5 lit b: „von diesen Arbeitnehmerinnen bzw. Arbeitnehmern hinsichtlich Lage und Dauer selbst festgelegt werden kann;“
  * § 1 Abs 2 Z 6 Satz 1: „Arbeitnehmer, für die folgende Vorschriften gelten:“
  * § 1 Abs 2 Z 6 lit a: „das Hausbesorgergesetz, BGBl. Nr. 16/1970;“
  * § 1 Abs 2 Z 6 lit b: „das Hausgehilfen- und Hausangestelltengesetz, BGBl. Nr. 235/1962;“
  * § 1 Abs 2 Z 6 lit c: „das Bundesgesetz über die Beschäftigung von Kindern und Jugendlichen 1987, BGBl. Nr. 599;“
  * § 1 Abs 2 Z 6 lit d: „das Landarbeitsgesetz 2021, BGBl. I Nr. 78/2021;“
  * § 1 Abs 2 Z 6 lit e: „das Seeschifffahrtsgesetz, BGBl. Nr. 174/1981, soweit für diese Arbeitnehmer kollektivvertragliche Regelungen entsprechend § 4 des Anhanges der Richtlinie 1999/63/EG gelten;“
  * § 1 Abs 2 Z 7: „Arbeitnehmer, die dem Bäckereiarbeiter/innengesetz 1996, BGBl. Nr. 410/1996, unterliegen;“
  * § 1 Abs 2 Z 8: „Arbeitnehmer, die in Theaterunternehmen im Sinne des § 1 Abs. 2 des Theaterarbeitsgesetzes (TAG), BGBl. I Nr. 100/2010, beschäftigt sind;“
  * § 1 Abs 2 Z 9: „Heimarbeiter, auf die das Heimarbeitsgesetz 1960, BGBl. Nr. 105/1961, anzuwenden ist.“
  * § 1 Abs 3: „Auf Arbeitnehmer gesetzlich anerkannter Kirchen und Religionsgesellschaften, die nicht in Betrieben beschäftigt sind, findet dieses Gesetz Anwendung, wenn keine gleichwertige interne Regelung besteht.“
* **§ 2 ARG:**
  * § 2 Abs 1 Satz 1: „Im Sinne dieses Bundesgesetzes ist“
  * § 2 Abs 1 Z 1: „Wochenendruhe eine ununterbrochene Ruhezeit von 36 Stunden, in die der Sonntag fällt (§ 3);“
  * § 2 Abs 1 Z 2: „Wochenruhe eine ununterbrochene Ruhezeit von 36 Stunden in der Kalenderwoche (§ 4);“
  * § 2 Abs 1 Z 3: „wöchentliche Ruhezeit sowohl die Wochenendruhe als auch die Wochenruhe;“
  * § 2 Abs 1 Z 4: „Ersatzruhe eine ununterbrochene Ruhezeit, die als Abgeltung für die während der wöchentlichen Ruhezeit geleistete Arbeit zusteht (§ 6);“
  * § 2 Abs 1 Z 5: „Feiertagsruhe eine ununterbrochene Ruhezeit von 24 Stunden, die frühestens um 0 Uhr und spätestens um 6 Uhr des gesetzlichen Feiertages beginnt (§ 7).“
  * § 2 Abs 2: „Während der Wochenend- und Feiertagsruhe darf im Rahmen der §§ 10 bis 18 nur die unumgänglich notwendige Anzahl von Arbeitnehmern beschäftigt werden.“
  * § 2 Abs 3: „Soweit in diesem Bundesgesetz personenbezogene Bezeichnungen noch nicht geschlechtsneutral formuliert sind, gilt die gewählte Form für beide Geschlechter.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026. Justiz, Norm ‚ARG §1‘: 3 Treffer (alle gelesen), ‚ARG §2‘: 2 Treffer (alle gelesen, zu Fragen der Ersatzruhe und
des Feiertagsentgelts, nicht zu den Begriffen). VwGH, Norm ‚ARG §1‘: 14 Treffer (10 gelesen). VfGH, Norm ‚ArbeitsruheG‘ (so führt der VfGH
das Gesetz): 9 Treffer in den Rechtssätzen am 27. Dezember 2026.

* VfGH 11. Juni 2004, G344/01 (`ECLI:AT:VFGH:2004:G344.2001`, zu § 9 Abs 5 und Art 21 B-VG): »Landeskrankenanstalten sind als "Betriebe" iSd
  Art21 Abs2 B-VG zu qualifizieren«. Das passt zur Gegenausnahme der Z 1 (Betrieb eines Landes); zu § 1 ARG selbst sagt die Entscheidung nichts.

* **RS0115486** (`ECLI:AT:OGH0002:2001:RS0115486`): »§ 1 ARG enthält ein Regel-Ausnahme-Verhältnis, das für die Beweislast ausschlaggebend ist.«
* **RS0113368** (`ECLI:AT:OGH0002:2000:RS0113368`): Ärzte im Beschäftigungsverhältnis zum Land Niederösterreich, die unter das nö SpitalsärzteG 1992
  fallen, »unterliegen insoweit auch dem Geltungsbereich des ARG.« (zum Zusammenspiel mit Z 1; die Aussage gilt für diese Ärzte).
* **RS0052228** (`ECLI:AT:OGH0002:1993:RS0052228`, zu § 1 Abs 2 Z 8 AZG und Z 5 ARG in der alten Fassung): Die Ausnahmen seien darin begründet,
  »daß der Aufgabenbereich leitender Angestellter eine Bindung an fixe Arbeitszeitgrenzen und an die Arbeitszeitverteilung des AZG kaum zuläßt«.
* VwGH 24. Februar 1998, 97/11/0188 (`ECLI:AT:VWGH:1998:1997110188.X05`, alte Z 5): »Entscheidungsbefugnis über Aufnahme, Kündigung und
  Entlassung von anderen Arbeitnehmern ist demnach nicht erforderlich.«
* VwGH 22. Oktober 1992, 92/18/0354 (`ECLI:AT:VWGH:1992:1992180354.X02`, alte Z 5): »Beim "leitenden Angestellten" iSd § 1 Abs 2 Z 8 AZG bzw
  des § 1 Abs 2 Z 5 ARG handelt es sich um einen Manager der "zweiten Ebene".«
* VwGH 22. Oktober 1990, 90/19/0318 (`ECLI:AT:VWGH:1990:1990190318.X02`, alte Z 5): Kein Einfluss eines Filialleiters auf die Geschäftspolitik des
  ganzen Unternehmens »schließt dies nicht die Einordnung dieses Filialleiters unter dem Begriff des "leitenden Angestellten" aus«.
* **RS0129760** (`ECLI:AT:OGH0002:2014:RS0129760`, zu § 1 Abs 2 Z 6 AZG, **Analogie** für Z 4 ARG): Die Begriffe seien »alternativ, also im Sinne
  von Lehrkräfte oder Erziehungskräfte sowie Unterrichtsanstalten oder Erziehungsanstalten auszulegen.«

## Spannungen

**Wortlautfragen.**
* Z 5 verbindet ‚leitende Angestellte oder sonstige Arbeitnehmerinnen und Arbeitnehmer, denen maßgebliche selbständige Entscheidungsbefugnis
  übertragen ist‘. Das Modell verlangt die Entscheidungsbefugnis von beiden; der Satz lässt auch lesen, dass nur die sonstigen sie brauchen.
* Z 3: ‚im gemeinsamen Haushalt lebende Ehegattin oder Ehegatte, eingetragene Partnerin oder Partner‘. Ob der gemeinsame Haushalt auch für die
  eingetragene Partnerschaft verlangt ist, lässt der Satz offen; lebt sie getrennt, ist das Ergebnis `offen`.
* Abs 3 sagt nur, wann das Gesetz bei Kirchen Anwendung findet, die nicht in Betrieben beschäftigen. Das Modell liest die Bedingung als
  abschließend: Besteht eine gleichwertige interne Regelung, gilt das Gesetz für diese Arbeitnehmer nicht.

* **Wochenruhe über die Wochengrenze (RS0117622):** Die Ruhe zählt auch, wenn sie in die nächste Kalenderwoche hineinragt, aber nur für eine
  Woche. Das Modell prüft wie `ARG.Wochenruhe.wochenruheOk` die 36 Stunden und zusätzlich, dass die Ruhe in der Woche beginnt; die einmalige
  Zuordnung gibt der Aufrufer.

**Annahme:** Wo eine Funktion keinen Stichtag nimmt, rechnet sie die gelesene Fassung. Das gilt auch für `argGilt` bei Z 2, 6 lit d und e, 7
und 9 (etwa das Landarbeitsgesetz 2021 für frühere Jahre).

## Befunde

* **Eine Ausnahme genügt (`arg_ausnahme_genuegt`):** Trifft eine Ziffer des Abs 2 zu, gilt das Gesetz nicht.
* **Angehörige und Leitende brauchen beides (`arg_leitende_brauchen_beides`):** Entscheidungsbefugnis (oder nahe Angehörigeneigenschaft) und eine
  Arbeitszeit, die nicht gemessen oder nicht im Voraus festgelegt wird oder selbst bestimmbar ist. Der Titel allein genügt nicht.
* **Gleich gebaut wie im Arbeitszeitgesetz:** Z 3 und Z 5 sind wie § 1 Abs 2 Z 7 und 8 AZG gebaut (gleiche Angehörige, gleiche
  Arbeitszeitmerkmale, gleiche Stichtage); das Modell benützt dafür dieselben Funktionen.
* **Kirchen (`arg_kirche`):** Bei Beschäftigten außerhalb von Betrieben hängt die Geltung an der gleichwertigen internen Regelung, in Betrieben nicht.
* **Nur die unumgänglich notwendige Zahl (`arg_zahl_begrenzt`):** Mehr Beschäftigte als notwendig sind auch bei erlaubter Arbeit zu viele.

**Annahmen:** Wer in Z 1 sowohl als auch in Z 4 fällt, ist nach Z 1 zu prüfen (‚soweit sie nicht bereits unter Z 1 fallen‘ ordnet nur den Vorrang);
die Begriffe der in Z 2, 7, 8 und 9 genannten Gesetze werden nicht nachgeprüft. Die aufgezählten Ausnahmen gibt der Aufrufer an; was er nicht
nennt, liegt nicht vor. Zeiten in Minuten ab Samstag 0 Uhr, wie in `ARG.Wochenruhe`.

## Nicht modelliert

* @nicht-modelliert p2/abs3: Gleichbehandlung der personenbezogenen Bezeichnungen (keine Rechenregel).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2 ARG, OGH RS0115486, RS0052228, VwGH 97/11/0188 | `arg_ausnahme_genuegt`, `arg_leitende_brauchen_beides`, `arg_kirche`, `arg_zahl_begrenzt`

set_option autoImplicit false

namespace AustrianLawLean.ARG.ArbeitsruheGeltung1

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-! ## § 1: Geltungsbereich -/

/-- Tag, ab dem die neuen Z 3 und 5 gelten (§ 33a Abs 27). -/
def reformTag : Datum := ⟨2018, 9, 1⟩

/-- Tag, ab dem die alte Z 3 aufgehoben war (§ 33a Abs 10). -/
def z3AltAus : Datum := ⟨2005, 1, 1⟩

/-- Tag, ab dem Z 8 in der gelesenen Fassung gilt (§ 33a Abs 17). -/
def z8Ab : Datum := ⟨2011, 1, 1⟩

/-- Die nahen Angehörigen der Z 3 (gleiche Aufzählung wie § 1 Abs 2 Z 7 AZG). -/
abbrev Angehoerige := AustrianLawLean.AZG.Geltungsbereich1.Angehoerige

/-- Die Fälle des § 1 Abs 2, je Ziffer (bei Z 6 je Buchstabe) einer. -/
inductive Ausnahme where
  /-- Arbeitsverhältnis zu Gebietskörperschaft oder Gemeindeverband; `betriebLandGemeindeVerband` und `betriebBund`: in einem Betrieb
      beschäftigt (lit a, lit b). -/
  | z1 (betriebLandGemeindeVerband betriebBund : Bool)
  | z2Kraftfahrlinie (zwingendeDienstrechtlicheRuhevorschriften : Bool)
  | z3 (wer : Angehoerige) (aufGrundDerMerkmale nichtGemessen selbstFestlegbar : Wertung)
  | z4 (lehrOderErziehungskraft unterrichtsOderErziehungsanstalt : Wertung)
  | z5 (entscheidungsbefugnis aufGrundDerMerkmale nichtGemessen selbstFestlegbar : Wertung)
  /-- Z 5 in der bis 31. August 2018 geltenden Fassung. -/
  | z5Alt (fuehrungsaufgaben : Wertung)
  | z6Hausbesorger
  | z6Hausgehilfen
  | z6Kjbg
  | z6Landarbeit
  | z6Seeschifffahrt (kollektivvertraglicheRegelungen : Bool)
  | z7Baeckerei
  | z8Theater
  | z9Heimarbeit
  deriving DecidableEq, Repr

/-- § 1 Abs 2 Z 3: Ist die Person ein naher Angehöriger? Die Klammer lautet wie in § 1 Abs 2 Z 7 AZG, daher dieselbe Funktion.
    @key p1/abs2/z3/satz1 -/
abbrev nah (wer : Angehoerige) : Wertung := AustrianLawLean.AZG.Geltungsbereich1.nah wer

/-- Die Arbeitszeitmerkmale der Z 3 und 5, gleich gebaut wie § 1 Abs 2 Z 7 und 8 AZG, daher dieselbe Funktion.
    @key p1/abs2/z3/lita
    @key p1/abs2/z3/litb
    @key p1/abs2/z5/lita
    @key p1/abs2/z5/litb -/
abbrev arbeitszeitFrei (aufGrundDerMerkmale nichtGemessen selbstFestlegbar : Wertung) : Wertung :=
  AustrianLawLean.AZG.Geltungsbereich1.arbeitszeitFrei aufGrundDerMerkmale nichtGemessen selbstFestlegbar

/-- Trifft die Ausnahme am Tag `tag` zu? Z 1 greift, wenn weder lit a noch lit b vorliegt. Z 4 liest ‚Lehr- und Erziehungskräfte an
    Unterrichts- und Erziehungsanstalten‘ alternativ (**Analogie** zu RS0129760).
    @key p1/abs2/satz1
    @key p1/abs2/z1/satz1
    @key p1/abs2/z1/lita
    @key p1/abs2/z1/litb
    @key p1/abs2/z2
    @key p1/abs2/z4
    @key p1/abs2/z5/satz1
    @key p1/abs2/z6/satz1
    @key p1/abs2/z6/lita
    @key p1/abs2/z6/litb
    @key p1/abs2/z6/litc
    @key p1/abs2/z6/litd
    @key p1/abs2/z6/lite
    @key p1/abs2/z7
    @key p1/abs2/z8
    @key p1/abs2/z9 -/
def trifftZu (tag : Datum) : Ausnahme → Wertung
  | .z1 a b => .ofBool (!a && !b)
  | .z2Kraftfahrlinie z => .ofBool z
  | .z3 wer m n s =>
    if Datum.le reformTag tag then .und (nah wer) (arbeitszeitFrei m n s)
    else if Datum.le z3AltAus tag then .nein else .offen
  | .z4 kraft anstalt => .und kraft anstalt
  | .z5 befugnis m n s => if Datum.le reformTag tag then .und befugnis (arbeitszeitFrei m n s) else .offen
  | .z5Alt f => if Datum.lt tag z3AltAus then .offen else if Datum.lt tag reformTag then f else .offen
  | .z6Hausbesorger | .z6Hausgehilfen | .z6Kjbg | .z6Landarbeit => .ja
  | .z6Seeschifffahrt kv => .ofBool kv
  | .z7Baeckerei | .z9Heimarbeit => .ja
  | .z8Theater => if Datum.le z8Ab tag then .ja else .offen

/-- Arbeitgeber im Sinn des § 1 Abs 3. -/
inductive Kirche where
  /-- Kein Arbeitgeber im Sinn des Abs 3. -/
  | keine
  /-- Gesetzlich anerkannte Kirche oder Religionsgesellschaft. -/
  | anerkannt (inBetrieb : Bool) (gleichwertigeInterneRegelung : Wertung)
  deriving DecidableEq, Repr

/-- § 1 Abs 3: Gilt das Gesetz für Arbeitnehmer einer Kirche, soweit kein Fall des Abs 2 vorliegt? In Betrieben nach Abs 1, sonst nur ohne
    gleichwertige interne Regelung.
    @key p1/abs3 -/
def kircheGilt : Kirche → Wertung
  | .keine => .ja
  | .anerkannt true _ => .ja
  | .anerkannt false g => .nicht g

/-- § 1: Gilt das Arbeitsruhegesetz? Für Arbeitnehmer aller Art, außer eine Ausnahme des Abs 2 trifft zu oder Abs 3 nimmt aus.
    @key p1/abs1 -/
def argGilt (tag : Datum) (ausnahmen : List Ausnahme) (kirche : Kirche) : Wertung :=
  .und (kircheGilt kirche) (ausnahmen.foldl (fun w a => .und w (.nicht (trifftZu tag a))) .ja)

/-! ## § 2: Begriffe -/

/-- § 2 Abs 1 Z 1: Wochenendruhe: 36 Stunden ununterbrochen, in die der Sonntag fällt (ganz, RS0052343 zu § 3); Beginn in Minuten ab
    Samstag 0 Uhr.
    @key p2/abs1/satz1
    @key p2/abs1/z1 -/
def istWochenendruheBegriff (beginn dauer : Nat) : Bool :=
  decide (36 * 60 ≤ dauer) && decide (beginn ≤ 24 * 60) && decide (ARG.Wochenruhe.sonntagEnde ≤ beginn + dauer)

/-- § 2 Abs 1 Z 2: Wochenruhe: 36 Stunden ununterbrochen, Beginn in der Kalenderwoche (`beginn` in Minuten ab Montag 0 Uhr). Ragt die Ruhe in
    die nächste Woche, zählt sie nach der Lesart von RS0117622 trotzdem, aber nur für eine Woche; so antwortet auch
    `ARG.Wochenruhe.wochenruheOk`, das den ganzen Wochentag nach § 4 verlangt.
    @key p2/abs1/z2 -/
def istWochenruheBegriff (beginn dauer : Nat) : Bool :=
  decide (36 * 60 ≤ dauer) && decide (beginn < 7 * 24 * 60)

/-- § 2 Abs 1 Z 3: Wöchentliche Ruhezeit ist sowohl die Wochenendruhe als auch die Wochenruhe.
    @key p2/abs1/z3 -/
def istWoechentlicheRuhezeit (wochenendruhe wochenruhe : Bool) : Bool := wochenendruhe || wochenruhe

/-- § 2 Abs 1 Z 4: Ersatzruhe: eine ununterbrochene Ruhezeit als Abgeltung für Arbeit in der wöchentlichen Ruhezeit. Ohne solche Arbeit
    (`arbeitMinuten = 0`) gibt es keine; eine unterbrochene Freizeit ist keine Ersatzruhe.
    @key p2/abs1/z4 -/
def istErsatzruheBegriff (ununterbrochen : Bool) (arbeitMinuten : Nat) : Bool := ununterbrochen && decide (0 < arbeitMinuten)

/-- § 2 Abs 1 Z 5: Feiertagsruhe: 24 Stunden ununterbrochen, Beginn frühestens 0 Uhr, spätestens 6 Uhr des gesetzlichen Feiertags. Dasselbe
    wie `ARG.Feiertage.feiertagsruheOk` (§ 7 Abs 1).
    @key p2/abs1/z5 -/
def istFeiertagsruheBegriff (beginnMinute dauerMinuten : Nat) : Bool := ARG.Feiertage.feiertagsruheOk beginnMinute dauerMinuten

/-- § 2 Abs 2: Während der Wochenend- und Feiertagsruhe darf im Rahmen der §§ 10 bis 18 nur die unumgänglich notwendige Zahl beschäftigt
    werden. Die notwendige Zahl ist eine Beurteilung im Einzelfall und daher Eingabe; `false` heißt: es sind zu viele.
    @key p2/abs2 -/
def zahlGedeckt (beschaeftigt notwendig : Nat) : Bool := decide (beschaeftigt ≤ notwendig)

/-! ## Sätze -/

/-- Befund (§ 1 Abs 2): Eine zutreffende Ausnahme genügt, ein offener Punkt daneben ändert daran nichts; ohne Ausnahme gilt das Gesetz. -/
theorem arg_ausnahme_genuegt :
    argGilt ⟨2026, 1, 1⟩ [.z7Baeckerei] .keine = .nein ∧ argGilt ⟨2026, 1, 1⟩ [.z4 .offen .offen, .z9Heimarbeit] .keine = .nein ∧
    argGilt ⟨2026, 1, 1⟩ [.z6Kjbg] .keine = .nein ∧ argGilt ⟨2026, 1, 1⟩ [] .keine = .ja ∧
    argGilt ⟨2026, 1, 1⟩ [.z4 .offen .ja] .keine = .offen := by
  decide

/-- Befund (§ 1 Abs 2 Z 1 bis 9): Jede Ziffer mit beiden Ausgängen. Die Gegenausnahmen lit a und b holen die Arbeitnehmer in Betrieben
    zurück. -/
theorem arg_ziffern :
    argGilt ⟨2026, 1, 1⟩ [.z1 false false] .keine = .nein ∧ argGilt ⟨2026, 1, 1⟩ [.z1 true false] .keine = .ja ∧
    argGilt ⟨2026, 1, 1⟩ [.z1 false true] .keine = .ja ∧ argGilt ⟨2026, 1, 1⟩ [.z2Kraftfahrlinie true] .keine = .nein ∧
    argGilt ⟨2026, 1, 1⟩ [.z2Kraftfahrlinie false] .keine = .ja ∧ argGilt ⟨2026, 1, 1⟩ [.z4 .ja .ja] .keine = .nein ∧
    argGilt ⟨2026, 1, 1⟩ [.z4 .ja .nein] .keine = .ja ∧ argGilt ⟨2026, 1, 1⟩ [.z6Hausbesorger] .keine = .nein ∧
    argGilt ⟨2026, 1, 1⟩ [.z6Hausgehilfen] .keine = .nein ∧ argGilt ⟨2026, 1, 1⟩ [.z6Landarbeit] .keine = .nein ∧
    argGilt ⟨2026, 1, 1⟩ [.z6Seeschifffahrt false] .keine = .ja ∧ argGilt ⟨2026, 1, 1⟩ [.z6Seeschifffahrt true] .keine = .nein ∧
    argGilt ⟨2026, 1, 1⟩ [.z8Theater] .keine = .nein ∧ argGilt ⟨2010, 12, 31⟩ [.z8Theater] .keine = .offen ∧
    argGilt ⟨2011, 1, 1⟩ [.z8Theater] .keine = .nein := by
  decide

/-- Befund (§ 1 Abs 2 Z 3 und 5): Befugnis oder Verwandtschaft allein genügt nicht, die freie Arbeitszeit allein auch nicht. Die Stichtage
    1. Jänner 2005 und 1. September 2018 sind beidseitig geprüft. -/
theorem arg_leitende_brauchen_beides :
    argGilt ⟨2026, 1, 1⟩ [.z5 .ja .ja .ja .nein] .keine = .nein ∧ argGilt ⟨2026, 1, 1⟩ [.z5 .ja .ja .nein .ja] .keine = .nein ∧
    argGilt ⟨2026, 1, 1⟩ [.z5 .nein .ja .ja .ja] .keine = .ja ∧ argGilt ⟨2026, 1, 1⟩ [.z5 .ja .ja .nein .nein] .keine = .ja ∧
    argGilt ⟨2026, 1, 1⟩ [.z5 .ja .nein .ja .ja] .keine = .ja ∧ argGilt ⟨2018, 8, 31⟩ [.z5 .ja .ja .ja .ja] .keine = .offen ∧
    argGilt ⟨2018, 9, 1⟩ [.z5 .ja .ja .ja .ja] .keine = .nein ∧ argGilt ⟨2017, 1, 1⟩ [.z5Alt .ja] .keine = .nein ∧
    argGilt ⟨2026, 1, 1⟩ [.z5Alt .ja] .keine = .offen ∧ argGilt ⟨2004, 12, 31⟩ [.z5Alt .ja] .keine = .offen ∧
    argGilt ⟨2026, 1, 1⟩ [.z3 .volljaehrigesKind .ja .nein .nein] .keine = .ja ∧
    argGilt ⟨2026, 1, 1⟩ [.z3 (.ehegatte true) .ja .ja .nein] .keine = .nein ∧
    argGilt ⟨2026, 1, 1⟩ [.z3 (.ehegatte false) .ja .ja .nein] .keine = .ja ∧
    argGilt ⟨2026, 1, 1⟩ [.z3 (.lebensgefaehrte 2) .ja .ja .nein] .keine = .ja ∧
    argGilt ⟨2026, 1, 1⟩ [.z3 (.lebensgefaehrte 3) .ja .nein .ja] .keine = .nein ∧
    argGilt ⟨2026, 1, 1⟩ [.z3 (.eingetragenerPartner false) .ja .ja .nein] .keine = .offen ∧
    argGilt ⟨2018, 8, 31⟩ [.z3 .elternteil .ja .ja .ja] .keine = .ja ∧ argGilt ⟨2004, 12, 31⟩ [.z3 .elternteil .ja .ja .ja] .keine = .offen ∧
    argGilt ⟨2005, 1, 1⟩ [.z3 .elternteil .ja .ja .ja] .keine = .ja ∧ nah .minderjaehrigesKind = .nein ∧ nah .sonstige = .nein := by
  decide +kernel

/-- Befund (§ 1 Abs 3): Außerhalb von Betrieben gilt das Gesetz für Kirchenbedienstete nur ohne gleichwertige interne Regelung; in
    Betrieben gilt es. -/
theorem arg_kirche :
    argGilt ⟨2026, 1, 1⟩ [] (.anerkannt false .ja) = .nein ∧ argGilt ⟨2026, 1, 1⟩ [] (.anerkannt false .nein) = .ja ∧
    argGilt ⟨2026, 1, 1⟩ [] (.anerkannt false .offen) = .offen ∧ argGilt ⟨2026, 1, 1⟩ [] (.anerkannt true .ja) = .ja ∧
    argGilt ⟨2026, 1, 1⟩ [.z7Baeckerei] (.anerkannt false .nein) = .nein := by
  decide

/-- Befund (§ 2 Abs 1): Grenzfälle der Begriffe: 36 Stunden mit dem ganzen Sonntag (Beginn Samstag 12 Uhr), eine Minute weniger nicht;
    Wochenruhe auch, wenn sie von Sonntag in die nächste Woche ragt; Feiertagsruhe mit Beginn bis 6 Uhr. -/
theorem arg_begriffe :
    istWochenendruheBegriff (12 * 60) (36 * 60) = true ∧ istWochenendruheBegriff (12 * 60) (36 * 60 - 1) = false ∧
    istWochenendruheBegriff (11 * 60) (36 * 60) = false ∧ istWochenendruheBegriff (25 * 60) (36 * 60) = false ∧
    istWochenruheBegriff 0 (36 * 60) = true ∧ istWochenruheBegriff (6 * 24 * 60 + 20 * 60) (36 * 60) = true ∧
    istWoechentlicheRuhezeit false true = true ∧ istWoechentlicheRuhezeit false false = false ∧
    istErsatzruheBegriff true 60 = true ∧ istErsatzruheBegriff true 0 = false ∧ istErsatzruheBegriff false 60 = false ∧
    istFeiertagsruheBegriff (6 * 60) (24 * 60) = true ∧ istFeiertagsruheBegriff (6 * 60 + 1) (24 * 60) = false := by
  decide

/-- Befund (§ 2 Abs 2): Genau die notwendige Zahl ist zulässig, einer mehr nicht. -/
theorem arg_zahl_begrenzt (n : Nat) : zahlGedeckt n n = true ∧ zahlGedeckt (n + 1) n = false := by
  refine ⟨by simp [zahlGedeckt], ?_⟩
  simp [zahlGedeckt]

/-- Befund (Grenzfälle §§ 1, 2): die nahen Angehörigen, die Stichtage der Z 3 und der alten Z 5 auf den Tag, die Begriffe auf die Minute. -/
theorem arg_geltung_grenzen :
    nah .elternteil = .ja ∧ nah .volljaehrigesKind = .ja ∧ nah (.eingetragenerPartner true) = .ja ∧
    argGilt ⟨2018, 9, 1⟩ [.z3 .elternteil .ja .ja .nein] .keine = .nein ∧ argGilt ⟨2026, 1, 1⟩ [.z3 .elternteil .ja .nein .ja] .keine = .nein ∧
    argGilt ⟨2026, 1, 1⟩ [.z5 .ja .ja .nein .ja] .keine = .nein ∧ argGilt ⟨2004, 12, 31⟩ [.z5Alt .nein] .keine = .offen ∧
    argGilt ⟨2005, 1, 1⟩ [.z5Alt .nein] .keine = .ja ∧ argGilt ⟨2018, 8, 31⟩ [.z5Alt .ja] .keine = .nein ∧
    argGilt ⟨2018, 9, 1⟩ [.z5Alt .ja] .keine = .offen ∧ argGilt ⟨2010, 1, 1⟩ [.z5Alt .ja] .keine = .nein ∧
    istWochenendruheBegriff (24 * 60) (36 * 60) = true ∧ istWochenendruheBegriff (24 * 60 + 1) (36 * 60) = false ∧
    istWochenendruheBegriff (24 * 60) (36 * 60 - 1) = false ∧ istWochenruheBegriff (7 * 24 * 60 - 1) (36 * 60) = true ∧
    istWochenruheBegriff (7 * 24 * 60) (36 * 60) = false ∧ istWochenruheBegriff 0 (36 * 60 - 1) = false ∧
    istErsatzruheBegriff true 1 = true := by
  decide +kernel

end AustrianLawLean.ARG.ArbeitsruheGeltung1
