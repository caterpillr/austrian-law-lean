import AustrianLawLean.AZG.Arbeitszeit
import AustrianLawLean.Grundlagen.Wertung

/-!
# Geltungsbereich, Regelungsebenen und Begriffe (§§ 1, 1a, 2 AZG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, AZG (Gesetzesnummer `10008238`): § 1 (`NOR40243238`), § 1a
(`NOR40090331`), § 2 (`NOR40114800`).

Zum Vergleich gelesen: § 1 in der Fassung vom 1. August 2018; dort lautete Z 8
‚leitende Angestellte, denen maßgebliche Führungsaufgaben selbstverantwortlich übertragen sind‘, Z 7 war aufgehoben (BGBl. I Nr. 159/2004,
ab 1. Jänner 2005). Die neuen Z 7 und 8 gelten ab 1. September 2018 (§ 34 Abs 37, BGBl. I Nr. 53/2018). Für Tage vor dem
1. Jänner 2005 antwortet das Modell zu Z 7 und Z 8 mit `offen`.

Zitate:
* **§ 1 AZG:**
  * § 1 Abs 1: „Die Bestimmungen dieses Bundesgesetzes gelten für die Beschäftigung von Arbeitnehmern (Lehrlingen), die das 18. Lebensjahr vollendet haben.“
  * § 1 Abs 2 Satz 1: „Ausgenommen vom Geltungsbereich dieses Bundesgesetzes sind:“
  * § 1 Abs 2 Z 1: „Arbeitnehmer, die in einem Arbeitsverhältnis zu einer Gebietskörperschaft, zu einer Stiftung, zu einem Fonds oder zu einer Anstalt stehen, sofern diese Einrichtungen von Organen einer Gebietskörperschaft oder von Personen verwaltet werden, die hiezu von Organen einer Gebietskörperschaft bestellt sind; die Bestimmungen dieses Bundesgesetzes gelten jedoch für Arbeitnehmer, die nicht im Bereich der Hoheitsverwaltung tätig sind, sofern für ihr Arbeitsverhältnis ein Kollektivvertrag wirksam ist;“
  * § 1 Abs 2 Z 2: „Arbeitnehmerinnen und Arbeitnehmer im Sinne des Landarbeitsgesetzes 2021, BGBl. I Nr. 78/2021;“
  * § 1 Abs 2 Z 3: „Arbeitnehmer, für die die Vorschriften des Bäckereiarbeiter/innengesetzes 1996, BGBl. Nr. 410, gelten;“
  * § 1 Abs 2 Z 4: „Arbeitnehmer, für die die Vorschriften des Hausgehilfen- und Hausangestelltengesetzes, BGBl. Nr. 235/1962, gelten;“
  * § 1 Abs 2 Z 5 Satz 1: „Arbeitnehmer,“
  * § 1 Abs 2 Z 5 lit a: „für die die Vorschriften des Hausbesorgergesetzes, BGBl. Nr. 16/1970, gelten;“
  * § 1 Abs 2 Z 5 lit b Satz 1: „denen die Hausbetreuung im Sinne des § 23 Abs. 1 Mietrechtsgesetz, BGBl. Nr. 520/1981, obliegt und die in einem Arbeitsverhältnis stehen“
  * § 1 Abs 2 Z 5 lit b lit aa: „zum Hauseigentümer oder zu einer im mehrheitlichen Eigentum des Hauseigentümers stehenden juristischen Person, soweit sich die zu betreuenden Häuser im Eigentum des Hauseigentümers befinden;“
  * § 1 Abs 2 Z 5 lit b lit bb: „zu einer im Sinne des § 7 Abs. 4b Wohnungsgemeinnützigkeitsgesetz, BGBl. Nr. 139/1979, gegründeten Gesellschaft.“
  * § 1 Abs 2 Z 5 Schlussteil: „Für diese Arbeitnehmer ist jedoch § 19 anzuwenden.“
  * § 1 Abs 2 Z 6: „Lehr- und Erziehungskräfte an Unterrichts- und Erziehungsanstalten, soweit sie nicht unter Z. 1 fallen;“
  * § 1 Abs 2 Z 7 Satz 1: „nahe Angehörige der Arbeitgeberin bzw. des Arbeitgebers (Eltern, volljährige Kinder, im gemeinsamen Haushalt lebende Ehegattin oder Ehegatte, eingetragene Partnerin oder Partner, sowie Lebensgefährtin oder Lebensgefährte, wenn seit mindestens drei Jahren ein gemeinsamer Haushalt besteht), deren gesamte Arbeitszeit auf Grund der besonderen Merkmale der Tätigkeit“
  * § 1 Abs 2 Z 7 lit a: „nicht gemessen oder im Voraus festgelegt wird, oder“
  * § 1 Abs 2 Z 7 lit b: „von diesen Arbeitnehmerinnen bzw. Arbeitnehmern hinsichtlich Lage und Dauer selbst festgelegt werden kann;“
  * § 1 Abs 2 Z 8 Satz 1: „leitende Angestellte oder sonstige Arbeitnehmerinnen und Arbeitnehmer, denen maßgebliche selbständige Entscheidungsbefugnis übertragen ist und deren gesamte Arbeitszeit auf Grund der besonderen Merkmale der Tätigkeit“
  * § 1 Abs 2 Z 8 lit a: „nicht gemessen oder im Voraus festgelegt wird, oder“
  * § 1 Abs 2 Z 8 lit b: „von diesen Arbeitnehmerinnen bzw. Arbeitnehmern hinsichtlich Lage und Dauer selbst festgelegt werden kann;“
  * § 1 Abs 2 Z 9: „Heimarbeiter im Sinne des Heimarbeitsgesetzes 1960, BGBl. Nr. 105/1961;“
  * § 1 Abs 2 Z 10: „Dienstnehmer, die unter das Krankenanstalten-Arbeitszeitgesetz, BGBl. I Nr. 8/1997, fallen.“
* **§ 1a AZG:**
  * § 1a Satz 1: „Soweit im Folgenden nicht Anderes bestimmt wird, können Regelungen, zu denen der Kollektivvertrag nach diesem Bundesgesetz ermächtigt ist, durch Betriebsvereinbarung zugelassen werden, wenn“
  * § 1a Z 1: „der Kollektivvertrag die Betriebsvereinbarung dazu ermächtigt, oder“
  * § 1a Z 2: „für die betroffenen Arbeitnehmer mangels Bestehen einer kollektivvertragsfähigen Körperschaft auf Arbeitgeberseite kein Kollektivvertrag abgeschlossen werden kann.“
* **§ 2 AZG:**
  * § 2 Abs 1 Satz 1: „Im Sinne dieses Bundesgesetzes ist:“
  * § 2 Abs 1 Z 1: „Arbeitszeit die Zeit vom Beginn bis zum Ende der Arbeit ohne die Ruhepausen;“
  * § 2 Abs 1 Z 2: „Tagesarbeitszeit die Arbeitszeit innerhalb eines ununterbrochenen Zeitraumes von vierundzwanzig Stunden;“
  * § 2 Abs 1 Z 3: „Wochenarbeitszeit die Arbeitszeit innerhalb des Zeitraumes von Montag bis einschließlich Sonntag.“
  * § 2 Abs 2 Satz 1: „Arbeitszeit im Sinne des Abs. 1 Z. 1 ist auch die Zeit, während der ein im übrigen im Betrieb Beschäftigter in seiner eigenen Wohnung oder Werkstätte oder sonst außerhalb des Betriebes beschäftigt wird.“
  * § 2 Abs 2 Satz 2: „Werden Arbeitnehmer von mehreren Arbeitgebern beschäftigt, so dürfen die einzelnen Beschäftigungen zusammen die gesetzliche Höchstgrenze der Arbeitszeit nicht überschreiten.“
  * § 2 Abs 3: „Soweit in diesem Bundesgesetz personenbezogene Bezeichnungen noch nicht geschlechtsneutral formuliert sind, gilt die gewählte Form für beide Geschlechter.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026. Justiz, Norm ‚AZG §1‘: 22 Treffer (alle gelesen); ‚AZG §1a‘: 0 Treffer; ‚AZG §2‘: 22 Treffer
(10 gelesen). VwGH, Norm ‚AZG §1 Abs2 Z8‘: 27 Treffer (10 gelesen), ‚AZG §1 Abs2 Z7‘: 0 Treffer, ‚AZG §2‘: 39 Treffer (10 gelesen).
VfGH, ‚AZG §1‘: 0 Treffer (Langform nicht gesucht). Dazu aus den Entscheidungstexten: OLG Innsbruck 15 Ra 28/25t.

* **RS0051249** (`ECLI:AT:OGH0002:1992:RS0051249`, 1992): »Der öffentlich - rechtlichen Kontroverse um den Begriff der
  Gebietskörperschaft kommt für die den privatrechtlichen Bereich betreffende Frage des Regelungsbereiches arbeitszeitrechtlicher
  Vorschriften keine entscheidende Bedeutung zu. Es ist jedenfalls für diesen Bereich der Lehre zu folgen, die die Gemeindeverbände dem
  Begriff der Gebietskörperschaften unterstellt.«
* **RS0129760** (`ECLI:AT:OGH0002:2014:RS0129760`, 2014, zu Z 6): »Die vom Gesetzgeber in § 1 Abs 2 Z 6 AZG formulierten Begriffe sind
  alternativ, also im Sinne von Lehrkräfte oder Erziehungskräfte sowie Unterrichtsanstalten oder Erziehungsanstalten auszulegen.«
* **RS0116255** (`ECLI:AT:OGH0002:2002:RS0116255`, 2002): »Die Ausnahmebestimmung des § 1 Abs 2 Z 6 AZG gilt nicht für den Abschnitt
  6a des AZG.« (Die §§ 19b bis 19g folgen in Paket 3.)
* **RS0051284** (`ECLI:AT:OGH0002:1975:RS0051284`, zur alten Z 8): »Leitender Angestellter auch dann, wenn er an Weisungen der
  Geschäftsleitung gebunden war, weil es eine völlige Entscheidungsfreiheit im Rahmen eines Arbeitsverhältnisses gar nicht geben kann.
  Die Weisungen dürfen aber nicht so weit gehen, dass damit praktisch die Entscheidungsbefugnis auf das bei sonstigen Arbeitnehmern
  übliche Maß eingeschränkt würde.« Die Entscheidungskette reicht bis 2024.
* OLG Innsbruck 29. Oktober 2025, 15 Ra 28/25t (`ECLI:AT:OLG0819:2025:0150RA00028.25T.1029.000`, zu Z 8 in der geltenden Fassung):
  Das Gericht sagt, das AZG fasse den Begriff des leitenden Angestellten weiter als das ArbVG; die Einordnung nach Z 8 prüfte es nicht
  nach, weil die Rechtsrüge dazu nichts ausführte.
* **RS0051309** (`ECLI:AT:OGH0002:1992:RS0051309`, zur alten Z 8): »Führungsaufgaben liegen nicht nur dann vor, wenn einem Angestellten
  Vorgesetztenfunktion zukommt, sondern auch, wenn ihn Entscheidungen auf kaufmännischem oder technischem Gebiet obliegen.«
* **RS0051261** (`ECLI:AT:OGH0002:1992:RS0051261`, zur alten Z 8): »Auch bezüglich eines von der Geltung des AZG ausgenommenen
  leitenden Angestellten kann mit KollV oder Einzelarbeitsvertrag eine Verpflichtung zur Vergütung von Überstunden begründet werden.«
* VwGH 26. September 2013, 2013/11/0116 (`ECLI:AT:VWGH:2013:2013110116.X02`, zur alten Z 8): Voraussetzung für den leitenden Angestellten
  ist, »dass dieser "wesentliche Teilbereiche" eines Betriebes eigenverantwortlich leitet, und - hiedurch - auf den Bestand und die
  Entwicklung des gesamten Unternehmens "Einfluss nimmt".«
* VwGH 24. Februar 1998, 97/11/0188 (`ECLI:AT:VWGH:1998:1997110188.X05`, zur alten Z 8): »Eine starke Bindung in diesem Bereich spricht
  gegen seine Stellung als leitender Angestellter.« (gemeint: Bindung bei der Einteilung der eigenen Arbeitszeit)
* VwGH 9. November 1999, 98/11/0206 (`ECLI:AT:VWGH:1999:1998110206.X03`): »Es ist Sache des eines Verstoßes gegen das AZG
  Beschuldigten, im Rahmen der ihm im Verwaltungsstrafverfahren treffenden Mitwirkungspflicht konkrete, durch Beweisanbote
  untermauerte Behauptungen bezüglich des Vorliegens der für die Verwirklichung des Ausnahmetatbestandes des § 1 Abs 2 Z 8 AZG
  maßgebenden Merkmale aufzustellen.«
* VwGH 15. Oktober 2015, 2013/11/0079 (`ECLI:AT:VWGH:2015:2013110079.X02`, zu § 2 Abs 2): »Ebenso erfasst die Regelung des § 2 Abs. 2
  zweiter Satz AZG, wonach dann, wenn Arbeitnehmer von mehreren Arbeitgebern beschäftigt werden, die einzelnen Beschäftigungen zusammen
  die gesetzliche Höchstgrenze der Arbeitszeit nicht überschreiten dürfen, nur (Mehrfach-)Beschäftigungen aufgrund von
  Arbeitsverhältnissen.« Danach folgen selbständige Tätigkeit, freies Dienstverhältnis, ehrenamtliche Tätigkeit und bloß familiäre
  Mitarbeit nicht.
* **RS0051403** (`ECLI:AT:OGH0002:1991:RS0051403`, zu § 2 und § 5): »Rufbereitschaft besteht darin, dass der Arbeitnehmer für den
  Arbeitgeber lediglich erreichbar sein muss.« Die Ruf- und die Reisezeit (§§ 20a, 20b) stehen in `AZG.Rufbereitschaft20a`.
* **RS0051331** (`ECLI:AT:OGH0002:1971:RS0051331`): »Die Zeit, die der Dienstnehmer braucht, um den Weg von der Wohnung zur
  Arbeitsstätte zurückzulegen, ist grundsätzlich nicht als Arbeitszeit zu beurteilen, weil sie vor Dienstbeginn oder nach Dienstende
  liegt.«

## Spannungen

**Wortlautfragen.**
* Z 8 verbindet ‚leitende Angestellte oder sonstige Arbeitnehmerinnen und Arbeitnehmer, denen maßgebliche selbständige
  Entscheidungsbefugnis übertragen ist‘. Das Modell verlangt die Entscheidungsbefugnis von beiden; der Satz lässt auch lesen, dass nur
  die ‚sonstigen‘ sie brauchen.
* Z 7: ‚im gemeinsamen Haushalt lebende Ehegattin oder Ehegatte, eingetragene Partnerin oder Partner‘. Ob der gemeinsame Haushalt
  auch für die eingetragene Partnerschaft verlangt ist, lässt der Satz offen; lebt sie getrennt, ist das Ergebnis `offen`.
* Z 6 gilt nur, ‚soweit sie nicht unter Z. 1 fallen‘. Das Modell wendet Z 6 nicht an, wenn ein Arbeitsverhältnis zu einer Einrichtung
  der Z 1 vorliegt, auch wenn die Gegenausnahme der Z 1 das AZG gelten lässt. Gelesen werden kann der Halbsatz auch so, dass nur die von
  Z 1 ausgenommenen Personen nicht unter Z 6 fallen.
* Z 5 lit b sublit aa nennt Häuser ‚soweit‘ im Eigentum des Hauseigentümers: Bei nur teilweise eigenen Häusern ist das Ergebnis `offen`.

## Befunde

* **Unter 18 gilt das Gesetz nicht (`azg_unter_18_nie`):** Ob das Kinder- und Jugendlichen-Beschäftigungsgesetz gilt, hängt von dessen
  eigenem Geltungsbereich ab.
* **Eine zutreffende Ausnahme genügt (`azg_ausnahme_schliesst_aus`).**
* **Leitende Angestellte brauchen beides (`azg_z8_braucht_beides`):** Entscheidungsbefugnis und eine Arbeitszeit, die nicht gemessen
  oder nicht im Voraus festgelegt wird oder selbst bestimmbar ist. Wer nur den Titel trägt, ist nicht ausgenommen.
* **Mehrere Arbeitgeber zählen zusammen (`azg_zwei_jobs`):** 8 und 5 Stunden am selben Tag sind 13 Stunden, mehr als zwölf.
* **Heimarbeit zählt wie Arbeit im Betrieb (`azg_ort_unerheblich`).**

**Annahmen:** Das Alter ist in vollendeten Jahren eingegeben. Die aufgezählten Ausnahmen gibt der Aufrufer an; was er nicht nennt,
liegt nicht vor. Uhrzeiten in Minuten.

## Nicht modelliert

* Die Verwaltung der Einrichtungen nach Z 1 durch Organe einer Gebietskörperschaft ist eine Eingabe; die Begriffe der in Z 2, 3, 4,
  9 und 10 genannten Gesetze werden nicht nachgeprüft.
* @nicht-modelliert p2/abs3: Gleichbehandlung der personenbezogenen Bezeichnungen (keine Rechenregel).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 1a, 2 AZG, OGH RS0051249, RS0129760 | `azg_unter_18_nie`, `azg_ausnahme_schliesst_aus`, `azg_z8_braucht_beides`, `azg_zwei_jobs`

set_option autoImplicit false

namespace AustrianLawLean.AZG.Geltungsbereich1

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-! ## § 1: Geltungsbereich -/

/-- Tag, ab dem die neuen Z 7 und 8 gelten (§ 34 Abs 37). -/
def reformTag : Datum := ⟨2018, 9, 1⟩

/-- Tag, ab dem die alte Z 7 aufgehoben war (§ 34 Abs 17). -/
def z7AltAus : Datum := ⟨2005, 1, 1⟩

/-- Arbeitgeber im Sinn der Z 1. -/
inductive Oeffentlich where
  | gebietskoerperschaft
  /-- Stiftung, Fonds oder Anstalt; `vonOrganenVerwaltet`: von Organen einer Gebietskörperschaft oder von Personen verwaltet, die sie
      bestellt haben. -/
  | stiftungFondsAnstalt (vonOrganenVerwaltet : Bool)
  deriving DecidableEq, Repr

/-- Arbeitgeber der Hausbetreuung nach Z 5 lit b. -/
inductive Hausherr where
  /-- Der Hauseigentümer oder eine mehrheitlich ihm gehörende juristische Person (sublit aa); `haeuser`: liegen die betreuten Häuser in
      seinem Eigentum (`ja`, `nein`, `offen` = nur zum Teil). -/
  | eigentuemer (haeuser : Wertung)
  /-- Gesellschaft nach § 7 Abs 4b WGG (sublit bb). -/
  | wggGesellschaft
  | sonstiger
  deriving DecidableEq, Repr

/-- Die nahen Angehörigen der Z 7. -/
inductive Angehoerige where
  | elternteil
  | volljaehrigesKind
  | minderjaehrigesKind
  | ehegatte (imHaushalt : Bool)
  | eingetragenerPartner (imHaushalt : Bool)
  | lebensgefaehrte (jahreGemeinsamerHaushalt : Nat)
  | sonstige
  deriving DecidableEq, Repr

/-- Die Fälle des § 1 Abs 2, je Ziffer einer. -/
inductive Ausnahme where
  | z1 (arbeitgeber : Oeffentlich) (hoheitsverwaltung kollektivvertrag : Bool)
  | z2Landarbeit
  | z3Baeckerei
  | z4Hausgehilfen
  | z5Hausbesorger
  | z5Hausbetreuung (hausherr : Hausherr)
  | z6 (lehrOderErziehungskraft unterrichtsOderErziehungsanstalt : Wertung)
  /-- `aufGrundDerMerkmale`: die gesamte Arbeitszeit ist es auf Grund der besonderen Merkmale der Tätigkeit; `nichtGemessen` ist lit a,
      `selbstFestlegbar` lit b. -/
  | z7 (wer : Angehoerige) (aufGrundDerMerkmale nichtGemessen selbstFestlegbar : Wertung)
  | z8 (entscheidungsbefugnis aufGrundDerMerkmale nichtGemessen selbstFestlegbar : Wertung)
  /-- Z 8 in der bis 31. August 2018 geltenden Fassung (maßgebliche Führungsaufgaben selbstverantwortlich übertragen). -/
  | z8Alt (fuehrungsaufgaben : Wertung)
  | z9Heimarbeit
  | z10KaAzg
  deriving DecidableEq, Repr

/-- Ist die Person ein naher Angehöriger im Sinn der Z 7? Die Klammer zählt abschließend auf; bei der eingetragenen Partnerschaft ohne
    gemeinsamen Haushalt offen.
    @key p1/abs2/z7/satz1 -/
def nah : Angehoerige → Wertung
  | .elternteil => .ja
  | .volljaehrigesKind => .ja
  | .minderjaehrigesKind => .nein
  | .ehegatte h => .ofBool h
  | .eingetragenerPartner true => .ja
  | .eingetragenerPartner false => .offen
  | .lebensgefaehrte j => .ofBool (decide (3 ≤ j))
  | .sonstige => .nein

/-- Die Arbeitszeitmerkmale der Z 7 und 8: auf Grund der Merkmale der Tätigkeit nicht gemessen oder nicht im Voraus festgelegt (lit a)
    oder von den Arbeitnehmern selbst festlegbar (lit b).
    @key p1/abs2/z7/lita
    @key p1/abs2/z7/litb
    @key p1/abs2/z8/lita
    @key p1/abs2/z8/litb -/
def arbeitszeitFrei (aufGrundDerMerkmale nichtGemessen selbstFestlegbar : Wertung) : Wertung :=
  .und aufGrundDerMerkmale (.oder nichtGemessen selbstFestlegbar)

/-- Trifft die Ausnahme am Tag `tag` zu? Z 6 stellt ‚Lehr- oder Erziehungskraft‘ an ‚Unterrichts- oder Erziehungsanstalten‘ alternativ
    (RS0129760); die Einschränkung ‚soweit sie nicht unter Z. 1 fallen‘ setzt `azgGilt` um.
    @key p1/abs2/satz1
    @key p1/abs2/z1
    @key p1/abs2/z2
    @key p1/abs2/z3
    @key p1/abs2/z4
    @key p1/abs2/z5/satz1
    @key p1/abs2/z5/lita
    @key p1/abs2/z5/litb/satz1
    @key p1/abs2/z5/litb/litaa
    @key p1/abs2/z5/litb/litbb
    @key p1/abs2/z6
    @key p1/abs2/z8/satz1
    @key p1/abs2/z9
    @key p1/abs2/z10 -/
def trifftZu (tag : Datum) : Ausnahme → Wertung
  | .z1 (.stiftungFondsAnstalt false) _ _ => .nein
  | .z1 _ hoheit kv => .ofBool (!(!hoheit && kv))
  | .z2Landarbeit | .z3Baeckerei | .z4Hausgehilfen | .z5Hausbesorger => .ja
  | .z5Hausbetreuung (.eigentuemer h) => h
  | .z5Hausbetreuung .wggGesellschaft => .ja
  | .z5Hausbetreuung .sonstiger => .nein
  | .z6 kraft anstalt => .und kraft anstalt
  | .z7 wer m n s =>
    if Datum.le reformTag tag then .und (nah wer) (arbeitszeitFrei m n s)
    else if Datum.le z7AltAus tag then .nein else .offen
  | .z8 befugnis m n s => if Datum.le reformTag tag then .und befugnis (arbeitszeitFrei m n s) else .offen
  | .z8Alt f => if Datum.lt tag z7AltAus then .offen else if Datum.lt tag reformTag then f else .offen
  | .z9Heimarbeit | .z10KaAzg => .ja

/-- § 1 Abs 2 Z 5 Schlussteil: Für Arbeitnehmer der Z 5 gilt § 19 dennoch (§ 19 folgt in Paket 3).
    @key p1/abs2/z5/s1 -/
def paragraf19Bleibt : Ausnahme → Bool
  | .z5Hausbesorger | .z5Hausbetreuung _ => true
  | _ => false

/-- § 1 Abs 2 Z 1: Steht die Person in einem Arbeitsverhältnis zu einer Einrichtung der Z 1? Eine Stiftung, ein Fonds oder eine Anstalt
    zählt nur, wenn Organe einer Gebietskörperschaft oder von ihnen Bestellte sie verwalten. -/
def unterZ1 : Ausnahme → Bool
  | .z1 (.stiftungFondsAnstalt false) _ _ => false
  | .z1 .. => true
  | _ => false

/-- § 1 Abs 2 Z 6: Die Ausnahme gilt nur, ‚soweit sie nicht unter Z. 1 fallen‘: Neben einer Einrichtung der Z 1 entscheidet allein Z 1
    mit ihrer Gegenausnahme. -/
def wirksameAusnahmen (ausnahmen : List Ausnahme) : List Ausnahme :=
  if ausnahmen.any unterZ1 then ausnahmen.filter (fun a => match a with | .z6 .. => false | _ => true) else ausnahmen

/-- § 1 Abs 1 und 2: Gilt das AZG? Ab dem vollendeten 18. Lebensjahr, außer eine der genannten Ausnahmen trifft zu; Z 6 neben Z 1
    wird nicht angewendet.
    @key p1/abs1
    @key p1/abs2/z6 -/
def azgGilt (tag : Datum) (alter : Nat) (ausnahmen : List Ausnahme) : Wertung :=
  .und (.ofBool (decide (18 ≤ alter)))
    ((wirksameAusnahmen ausnahmen).foldl (fun w a => .und w (.nicht (trifftZu tag a))) .ja)

/-! ## § 1a: Regelungsebenen -/

/-- Wer nach dem AZG eine Verlängerung oder Abweichung zulassen oder vereinbaren kann. -/
inductive Regelungsebene where
  | gesetz
  | kollektivvertrag
  | betriebsvereinbarung
  | einzelvereinbarung
  | arbeitsinspektorat
  deriving DecidableEq, Repr

/-- Lage zur Ermächtigung eines Kollektivvertrags. -/
structure KvLage where
  /-- Der Kollektivvertrag selbst lässt die Regelung zu. -/
  kvLaesstZu : Bool
  /-- Eine Betriebsvereinbarung lässt sie zu. -/
  bvLaesstZu : Bool
  /-- § 1a Z 1: Der Kollektivvertrag ermächtigt die Betriebsvereinbarung dazu. -/
  kvErmaechtigtBv : Bool
  /-- § 1a Z 2: Mangels einer kollektivvertragsfähigen Körperschaft auf Arbeitgeberseite kann kein Kollektivvertrag abgeschlossen werden. -/
  keineKvFaehigeKoerperschaft : Bool
  deriving DecidableEq, Repr

/-- § 1a: Kann die Betriebsvereinbarung anstelle des Kollektivvertrags zulassen? Nur unter Z 1 oder Z 2. Bestimmt eine Vorschrift des
    Gesetzes etwas anderes (‚Soweit im Folgenden nicht Anderes bestimmt wird‘), gilt diese (`offen`).
    @key p1a/t1/satz1
    @key p1a/z1
    @key p1a/z2 -/
def bvErsetztKv (l : KvLage) (andersBestimmt : Bool) : Wertung :=
  if andersBestimmt then .offen else .ofBool (l.kvErmaechtigtBv || l.keineKvFaehigeKoerperschaft)

/-- Ist eine dem Kollektivvertrag vorbehaltene Regelung zugelassen (durch ihn selbst oder nach § 1a durch Betriebsvereinbarung)?
    Alle Verlängerungen der §§ 4 bis 4c, die der Kollektivvertrag zulässt, verwenden diese eine Funktion. -/
def kvOderBv (l : KvLage) : Bool :=
  l.kvLaesstZu || (l.bvLaesstZu && (l.kvErmaechtigtBv || l.keineKvFaehigeKoerperschaft))

/-! ## § 2: Begriff der Arbeitszeit -/

/-- Ort der Arbeit (§ 2 Abs 2 Satz 1). -/
inductive Ort where
  | betrieb
  | eigeneWohnungOderWerkstatt
  | sonstAusserhalb
  deriving DecidableEq, Repr

/-- Ein Stück Arbeit ohne Pause: Beginn in Minuten ab einem festen Zeitpunkt, Dauer in Minuten. -/
structure Block where
  beginn : Nat
  dauer : Nat
  ort : Ort
  deriving DecidableEq, Repr

/-- Minuten des Blocks im Fenster `[von, von + laenge)`. -/
def imFenster (von laenge : Nat) (b : Block) : Nat :=
  min (b.beginn + b.dauer) (von + laenge) - max b.beginn von

/-- § 2 Abs 1 Z 1 und 2: Tagesarbeitszeit, die Arbeitszeit ohne Pausen innerhalb von 24 Stunden ab `von`, gleich an welchem Ort
    (§ 2 Abs 2 Satz 1: auch in der eigenen Wohnung oder außerhalb des Betriebs).
    @key p2/abs1/satz1
    @key p2/abs1/z1
    @key p2/abs1/z2
    @key p2/abs2/satz1 -/
def tagesarbeitszeit (von : Nat) (bloecke : List Block) : Nat :=
  (bloecke.map (imFenster von 1440)).foldl (· + ·) 0

/-- § 2 Abs 1 Z 3: Wochenarbeitszeit von Montag (`montag`, Minute 0 des Montags) bis einschließlich Sonntag (7 Tage zu 1440 Minuten).
    @key p2/abs1/z3 -/
def wochenarbeitszeit (montag : Nat) (bloecke : List Block) : Nat :=
  (bloecke.map (imFenster montag (7 * 1440))).foldl (· + ·) 0

/-- Art einer Beschäftigung (§ 2 Abs 2 Satz 2 mit VwGH 2013/11/0079). -/
inductive BeschaeftigungsArt where
  | arbeitsverhaeltnis
  | freierDienstvertrag
  | selbststaendig
  | ehrenamt
  | familiaer
  deriving DecidableEq, Repr

/-- Eine Beschäftigung mit den Arbeitsstunden je Tag, Montag bis Sonntag. -/
structure Beschaeftigung where
  art : BeschaeftigungsArt
  woche : Arbeitszeit.Woche
  deriving Repr

/-- Zwei Wochen tageweise addiert. -/
def plus : Arbeitszeit.Woche → Arbeitszeit.Woche → Arbeitszeit.Woche
  | [], b => b
  | a, [] => a
  | a :: s, b :: t => (a + b) :: plus s t

/-- § 2 Abs 2 Satz 2: Die Beschäftigungen aus Arbeitsverhältnissen zusammen, tageweise.
    @key p2/abs2/satz2 -/
def gesamtWoche (b : List Beschaeftigung) : Arbeitszeit.Woche :=
  (b.filter (fun x => decide (x.art = .arbeitsverhaeltnis))).foldl (fun w x => plus w x.woche) []

/-- § 2 Abs 2 Satz 2 mit § 9 Abs 1: Verstöße der Summe gegen die Höchstgrenzen von 12 Stunden täglich und 60 wöchentlich. Die
    Höchstgrenzen gelten so ab dem 1. September 2018 (§ 34 Abs 37); vor diesem Tag keine Antwort (`none`). Ob auch der Durchschnitt des
    § 9 Abs 4 über alle Arbeitsverhältnisse zu rechnen ist, ist nicht entschieden. -/
def zusammenVerstoesse (tag : Datum) (b : List Beschaeftigung) : Option (List Arbeitszeit.Verstoss) :=
  if Datum.lt tag reformTag then none else some (Arbeitszeit.hoechstgrenzenVerstoesse (gesamtWoche b))

/-! ## Sätze -/

/-- Befund (§ 1 Abs 1): Unter 18 gilt das Gesetz nie. -/
theorem azg_unter_18_nie (tag : Datum) (alter : Nat) (a : List Ausnahme) (h : alter < 18) : azgGilt tag alter a = .nein := by
  have : decide (18 ≤ alter) = false := by simp; omega
  simp [azgGilt, this, Wertung.und, Wertung.ofBool]

/-- Befund (§ 1 Abs 2): Trifft eine Ausnahme fest zu, gilt das Gesetz nicht, ein weiterer Grund ändert daran nichts. -/
theorem azg_ausnahme_schliesst_aus :
    azgGilt ⟨2026, 1, 1⟩ 30 [.z3Baeckerei] = .nein ∧ azgGilt ⟨2026, 1, 1⟩ 30 [.z6 .offen .offen, .z9Heimarbeit] = .nein ∧
    azgGilt ⟨2026, 1, 1⟩ 30 [] = .ja ∧ azgGilt ⟨2026, 1, 1⟩ 18 [] = .ja ∧ azgGilt ⟨2026, 1, 1⟩ 17 [] = .nein := by
  decide

/-- Befund (§ 1 Abs 2 Z 8): Entscheidungsbefugnis und freie Arbeitszeit müssen beide vorliegen; vor dem 1. September 2018 gilt der neue
    Test nicht. -/
theorem azg_z8_braucht_beides :
    azgGilt ⟨2026, 1, 1⟩ 40 [.z8 .ja .ja .ja .nein] = .nein ∧ azgGilt ⟨2026, 1, 1⟩ 40 [.z8 .ja .ja .nein .ja] = .nein ∧
    azgGilt ⟨2026, 1, 1⟩ 40 [.z8 .nein .ja .ja .ja] = .ja ∧ azgGilt ⟨2026, 1, 1⟩ 40 [.z8 .ja .ja .nein .nein] = .ja ∧
    azgGilt ⟨2026, 1, 1⟩ 40 [.z8 .ja .nein .ja .ja] = .ja ∧ azgGilt ⟨2018, 8, 31⟩ 40 [.z8 .ja .ja .ja .ja] = .offen ∧
    azgGilt ⟨2018, 9, 1⟩ 40 [.z8 .ja .ja .ja .ja] = .nein ∧ azgGilt ⟨2017, 1, 1⟩ 40 [.z8Alt .ja] = .nein ∧
    azgGilt ⟨2026, 1, 1⟩ 40 [.z8Alt .ja] = .offen ∧ azgGilt ⟨2004, 1, 1⟩ 40 [.z8Alt .ja] = .offen := by
  decide

/-- Beispiele zu Z 7: Ehegattin im Haushalt mit freier Arbeitszeit ist ausgenommen, die Lebensgefährtin erst ab drei Jahren; zwischen
    2005 und dem 31. August 2018 gab es die Ausnahme nicht. -/
theorem azg_z7_beispiele :
    azgGilt ⟨2026, 1, 1⟩ 40 [.z7 (.ehegatte true) .ja .ja .nein] = .nein ∧
    azgGilt ⟨2026, 1, 1⟩ 40 [.z7 (.ehegatte false) .ja .ja .nein] = .ja ∧
    azgGilt ⟨2026, 1, 1⟩ 40 [.z7 (.lebensgefaehrte 2) .ja .ja .nein] = .ja ∧
    azgGilt ⟨2026, 1, 1⟩ 40 [.z7 (.lebensgefaehrte 3) .ja .nein .ja] = .nein ∧
    azgGilt ⟨2026, 1, 1⟩ 40 [.z7 .volljaehrigesKind .ja .nein .nein] = .ja ∧
    azgGilt ⟨2026, 1, 1⟩ 40 [.z7 .minderjaehrigesKind .ja .ja .ja] = .ja ∧
    azgGilt ⟨2026, 1, 1⟩ 40 [.z7 (.eingetragenerPartner false) .ja .ja .nein] = .offen ∧
    azgGilt ⟨2018, 1, 1⟩ 40 [.z7 .elternteil .ja .ja .ja] = .ja := by
  decide

/-- Beispiele zu Z 1 und Z 5: Die Gegenausnahme verlangt beides (nicht Hoheitsverwaltung und Kollektivvertrag); eine nicht von der
    Gebietskörperschaft verwaltete Anstalt fällt nicht darunter; nur teilweise eigene Häuser bleiben offen. -/
theorem azg_z1_z5_beispiele :
    azgGilt ⟨2026, 1, 1⟩ 30 [.z1 .gebietskoerperschaft false true] = .ja ∧
    azgGilt ⟨2026, 1, 1⟩ 30 [.z1 .gebietskoerperschaft true true] = .nein ∧
    azgGilt ⟨2026, 1, 1⟩ 30 [.z1 .gebietskoerperschaft false false] = .nein ∧
    azgGilt ⟨2026, 1, 1⟩ 30 [.z1 (.stiftungFondsAnstalt false) false false] = .ja ∧
    azgGilt ⟨2026, 1, 1⟩ 30 [.z1 (.stiftungFondsAnstalt true) false false] = .nein ∧
    azgGilt ⟨2026, 1, 1⟩ 30 [.z5Hausbetreuung (.eigentuemer .offen)] = .offen ∧
    azgGilt ⟨2026, 1, 1⟩ 30 [.z5Hausbetreuung .sonstiger] = .ja ∧ azgGilt ⟨2026, 1, 1⟩ 30 [.z5Hausbetreuung .wggGesellschaft] = .nein ∧
    paragraf19Bleibt .z5Hausbesorger = true ∧ paragraf19Bleibt (.z5Hausbetreuung .wggGesellschaft) = true ∧
    paragraf19Bleibt .z3Baeckerei = false := by
  decide

/-- Beispiele zu § 1a: Betriebsvereinbarung nur mit Ermächtigung oder ohne kollektivvertragsfähige Körperschaft; der Kollektivvertrag
    selbst genügt immer. -/
theorem azg_paragraf_1a :
    bvErsetztKv ⟨false, true, false, false⟩ false = .nein ∧ bvErsetztKv ⟨false, true, true, false⟩ false = .ja ∧
    bvErsetztKv ⟨false, true, false, true⟩ false = .ja ∧ bvErsetztKv ⟨false, true, true, true⟩ true = .offen ∧
    kvOderBv ⟨true, false, false, false⟩ = true ∧ kvOderBv ⟨false, true, false, false⟩ = false ∧
    kvOderBv ⟨false, true, true, false⟩ = true ∧ kvOderBv ⟨false, false, true, true⟩ = false ∧
    kvOderBv ⟨false, true, false, true⟩ = true := by
  decide

/-- Befund (§ 2 Abs 2 Satz 2): Zwei Arbeitsverhältnisse werden tageweise addiert; ein freier Dienstvertrag daneben zählt nicht. -/
theorem azg_zwei_jobs :
    zusammenVerstoesse ⟨2026, 1, 1⟩ [⟨.arbeitsverhaeltnis, [8, 8, 8, 8, 8, 0, 0]⟩, ⟨.arbeitsverhaeltnis, [5, 0, 0, 0, 0, 0, 0]⟩]
      = some [.tagesarbeitszeit] ∧
    zusammenVerstoesse ⟨2026, 1, 1⟩ [⟨.arbeitsverhaeltnis, [8, 8, 8, 8, 8, 0, 0]⟩, ⟨.freierDienstvertrag, [5, 0, 0, 0, 0, 0, 0]⟩]
      = some [] ∧
    zusammenVerstoesse ⟨2026, 1, 1⟩ [⟨.arbeitsverhaeltnis, [10, 10, 10, 10, 10, 0, 0]⟩, ⟨.arbeitsverhaeltnis, [0, 0, 0, 0, 0, 10, 1]⟩]
      = some [.wochenarbeitszeit] ∧
    zusammenVerstoesse ⟨2026, 1, 1⟩ [⟨.arbeitsverhaeltnis, [10, 10, 10, 10, 10, 0, 0]⟩, ⟨.arbeitsverhaeltnis, [0, 0, 0, 0, 0, 10, 0]⟩]
      = some [] ∧
    zusammenVerstoesse ⟨2018, 9, 1⟩ [⟨.arbeitsverhaeltnis, [13]⟩] = some [.tagesarbeitszeit] ∧
    zusammenVerstoesse ⟨2018, 8, 31⟩ [⟨.arbeitsverhaeltnis, [13]⟩] = none := by
  decide

/-- Befund (§ 1 Abs 2 Z 6 neben Z 1): Wer in einem Arbeitsverhältnis zu einer Gemeinde mit Kollektivvertrag und außerhalb der
    Hoheitsverwaltung lehrt, ist nicht nach Z 6 ausgenommen; ohne Z 1 schon. Eine Anstalt ohne Verwaltung durch die Gebietskörperschaft
    fällt nicht unter Z 1. -/
theorem azg_z6_neben_z1 :
    azgGilt ⟨2026, 1, 1⟩ 30 [.z1 .gebietskoerperschaft false true, .z6 .ja .ja] = .ja ∧
    azgGilt ⟨2026, 1, 1⟩ 30 [.z6 .ja .ja, .z1 .gebietskoerperschaft false true] = .ja ∧
    azgGilt ⟨2026, 1, 1⟩ 30 [.z6 .ja .ja] = .nein ∧
    azgGilt ⟨2026, 1, 1⟩ 30 [.z1 .gebietskoerperschaft false false, .z6 .ja .ja] = .nein ∧
    azgGilt ⟨2026, 1, 1⟩ 30 [.z1 (.stiftungFondsAnstalt false) false false, .z6 .ja .ja] = .nein ∧
    unterZ1 (.z1 (.stiftungFondsAnstalt true) false false) = true ∧ unterZ1 .z9Heimarbeit = false := by
  decide

/-- Befund (§ 2 Abs 2 Satz 1): Der Ort der Arbeit ändert an der Arbeitszeit nichts. -/
theorem azg_ort_unerheblich (von : Nat) (beginn dauer : Nat) (a b : Ort) :
    tagesarbeitszeit von [⟨beginn, dauer, a⟩] = tagesarbeitszeit von [⟨beginn, dauer, b⟩] := rfl

/-- Beispiele zu § 2 Abs 1: Eine Schicht von 20 bis 4 Uhr zählt im Fenster ab 20 Uhr des ersten Tages mit 8 Stunden, im Kalendertag nur
    mit 4; die Woche endet mit dem Sonntag. -/
theorem azg_fenster_beispiele :
    tagesarbeitszeit 0 [⟨1200, 480, .betrieb⟩] = 240 ∧ tagesarbeitszeit 1200 [⟨1200, 480, .betrieb⟩] = 480 ∧
    tagesarbeitszeit 0 [⟨60, 120, .betrieb⟩, ⟨300, 60, .sonstAusserhalb⟩] = 180 ∧
    wochenarbeitszeit 0 [⟨6 * 1440 + 1380, 120, .betrieb⟩] = 60 ∧ wochenarbeitszeit (7 * 1440) [⟨6 * 1440 + 1380, 120, .betrieb⟩] = 60 := by
  decide

/-- Grenzen zu § 1 Abs 2 Z 6 bis 8: jeder nahe Angehörige, die Stichtage 1. Jänner 2005 und 1. September 2018 auf beiden Seiten. -/
theorem azg_ausnahmen_stichtage :
    nah .elternteil = .ja ∧ nah .volljaehrigesKind = .ja ∧ nah (.eingetragenerPartner true) = .ja ∧ nah .sonstige = .nein ∧
    trifftZu ⟨2026, 1, 1⟩ (.z6 .ja .nein) = .nein ∧
    trifftZu ⟨2004, 12, 31⟩ (.z7 .elternteil .ja .ja .ja) = .offen ∧ trifftZu ⟨2005, 1, 1⟩ (.z7 .elternteil .ja .ja .ja) = .nein ∧
    trifftZu ⟨2018, 8, 31⟩ (.z7 .elternteil .ja .ja .ja) = .nein ∧ trifftZu ⟨2018, 9, 1⟩ (.z7 .elternteil .ja .ja .ja) = .ja ∧
    trifftZu ⟨2004, 12, 31⟩ (.z8Alt .ja) = .offen ∧ trifftZu ⟨2005, 1, 1⟩ (.z8Alt .ja) = .ja ∧
    trifftZu ⟨2018, 8, 31⟩ (.z8Alt .ja) = .ja ∧ trifftZu ⟨2018, 9, 1⟩ (.z8Alt .ja) = .offen := by
  decide +kernel

end AustrianLawLean.AZG.Geltungsbereich1
