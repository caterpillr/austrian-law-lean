import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.MarkSchG.Ansprueche

/-!
# Urheberrecht: Unterlassung und Beseitigung (§§ 81 bis 84 UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 81 (`NOR40258199`), § 82 (`NOR40041647`),
§ 83 (`NOR12024490`), § 84 (`NOR12024491`).

Ergänzend gelesen: § 116 Abs 19 (Inkrafttreten des § 81 Abs 1a).

Zitate:
* **§ 81 Abs 1 UrhG:** „Wer in einem auf dieses Gesetz gegründeten Ausschließungsrecht verletzt worden ist oder eine solche Verletzung zu besorgen hat, kann auf
  Unterlassung klagen. Der Inhaber eines Unternehmens kann hierauf auch dann geklagt werden, wenn eine solche Verletzung im Betrieb seines Unternehmens von einem
  Bediensteten oder Beauftragten begangen worden ist oder droht; § 81 Abs. 1a gilt sinngemäß.“
* **§ 81 Abs 1a Satz 2 UrhG:** „Wenn bei diesem die Voraussetzungen für einen Ausschluss der Verantwortlichkeit nach den Art. 4 bis 6 der Verordnung (EU) 2022/2065
  über einen Binnenmarkt für digitale Dienste und zur Änderung der Richtlinie 2000/31/EG (Gesetz über digitale Dienste), ABl. Nr. L 277 vom 27.10.2022, S. 1,
  vorliegen, kann er jedoch erst nach Abmahnung geklagt werden.“
* **§ 82 Abs 4 Satz 2 UrhG:** „Namentlich dürfen Werkstücke nicht bloß deshalb vernichtet werden, weil die Quellenangabe fehlt oder dem Gesetz nicht entspricht.“
* **§ 82 Abs 6 Satz 2 UrhG:** „Der Anspruch kann während der Dauer des verletzten Rechtes so lange geltend gemacht werden, als solche Gegenstände vorhanden sind.“
* **§ 83 Abs 3 Satz 1 UrhG:** „Bei Werken der Baukunst kann der Urheber auf Grund des § 81 eine unbefugte Änderung nicht untersagen.“
* **§ 84 Abs 3 Satz 1 UrhG:** „Eingriffsgegenstände unterliegen in den Fällen der §§ 79 und 80 dem Beseitigungsanspruch nur, wenn sie zur widerrechtlichen Verbreitung
  bestimmt sind.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltung

§ 81 Abs 1a in dieser Fassung seit 17. Februar 2024 (§ 116 Abs 19). Die Vorfassung (`NOR40078175`, seit 22. Juni 2006) lautete gleich, nur mit den Haftungsausschlüssen der
§§ 13 bis 17 ECG; `klageGegen` rechnet sie mit derselben Eingabe. Für Klagstage vor dem 22. Juni 2006 antwortet der Vermittlerfall offen. § 82 gilt in der heutigen
Fassung seit 1. Juli 2003, §§ 83 und 84 seit 1936. Wer überhaupt geschützt ist (§§ 94 ff), ist nicht gerechnet.

## Rechtsprechung

Abfragen `ris.py judikatur "UrhG §81" --gericht Justiz` (94 Rechtssätze, alle geholt) sowie §§ 82 bis 84 (9, 3 und 1 Rechtssatz).
* **RS0037661 (OGH 4Ob87/94 u. a.):** »Bei der Gefahr des Zuwiderhandelns ist zu unterscheiden, ob der zu einer bestimmten Unterlassung Verpflichtete bereits einmal
  zuwidergehandelt oder ob er sich bisher rechtmäßig verhalten hat.« Im ersten Fall wird die Wiederholungsgefahr vermutet und ist vom Beklagten zu widerlegen, im
  zweiten muss das Zuwiderhandeln unmittelbar drohen; davon hängt `unterlassung` ab.
* **RS0077965 (OGH 4Ob306/70 u. a.):** »Auch der Unterlassungsanspruch nach § 78 UrhG setzt Wiederholungsgefahr voraus.«
* **RS0077265 (OGH 4Ob90/90 u. a.):** »Der Unterlassungsanspruch nach § 81 Abs 1 UrhG leitet sich aus dem Ausschließlichkeitsrecht ab und setzt kein Verschulden
  voraus. Er richtet sich nicht nur gegen den Täter selbst, sondern auch gegen Anstifter und Gehilfen.« Gehilfe ist nur, wer den Täter bewusst fördert (RS0031329).
* **RS0115377 (OGH 4Ob127/01g u. a.):** »Dem urheberrechtlichen Unterlassungsanspruch kann das durch Art 10 EMRK geschützte Recht der freien Meinungsäußerung
  entgegenstehen.« Ob es überwiegt, ist die Eingabe `meinungsfreiheitUeberwiegt`.
* **RS0077954 (OGH 13Os84/75 u. a.):** »Das "Recht am eigenen Bild" im Sinne des § 78 UrhG genießt keinen strafrechtlichen Schutz nach § 91 UrhG; ein Verstoß
  gegen § 78 UrhG kann daher nicht strafrechtlich geahndet werden, sondern nur zivilrechtliche Ansprüche (§§ 81, 82, allenfalls 87 UrhG) begründen.«
* **RS0077161 (OGH):** »Auch der Beseitigungsanspruch nach § 82 Abs 1 UrhG setzt die Verletzung eines auf das UrhG gegründeten Ausschließungsrechtes voraus; ein
  solches liegt im Anspruch des Lichtbildherstellers auf Anbringung der fehlenden Herstellerbezeichnung und damit auf Beseitigung des durch das Fehlen dieser
  Bezeichnung geschaffenen gesetzwidrigen Zustandes.«
* **RS0129808 (OGH):** »Ein Unterlassungsanspruch gegen die in § 81 Abs 1a UrhG genannten Diensteanbieter setzt eine Abmahnung voraus. Dieses Erfordernis ist nur
  erfüllt, wenn die Rechtsverletzung für den Provider durch die Abmahnung ohne Notwendigkeit weiterer Nachforschungen offenkundig wird.« Das ist der Inhalt der
  Eingabe zur Abmahnung; der Satz steht zur Fassung vor 2024 (Verweis auf das ECG).
* **RS0077282 (OGH):** »Da zur Erfüllung des Beseitigungsanspruches im allgemeinen nur der Eigentümer in der Lage ist, kann der Anspruch nicht gegen denjenigen
  gerichtet werden, der bloß die Herstellung oder Verbreitung jener Eingriffsgegenstände durch Auftragserteilung veranlaßt hat.«
* **RS0077646 (OGH 3Ob383/56 u. a.):** »Der Architekt hat bei einer unbefugten Änderung seines Werkes lediglich den Anspruch auf Ausschilderung.«
* **RS0077116 (OGH):** Wer den Titelschutz des § 80 in Anspruch nimmt, muss den Titel im Verhältnis zum Verletzer befugt benutzen; nicht gerechnet.
* **4Ob121/17y (OGH 24. Oktober 2017, Volltext gelesen; Fassung mit ECG-Verweis):** § 81 Abs 1a gibt einen direkten Anspruch gegen den Access-Provider, nicht nur
  nachrangig nach dem Verletzer. Bei einer Sperrverfügung sind Eigentum und Rechtsdurchsetzung gegen unternehmerische Freiheit und Informationsfreiheit abzuwägen; das ist die
  Eingabe `sperreUnverhaeltnismaessig`.
* **RS0077633 (OGH 4Ob101/93 u. a.):** § 20 Abs 1 gibt dem Urheber das ausschließliche Recht, die Urheberbezeichnung zu bestimmen; darauf stützt sich
  `.urheberpersoenlichkeit`.
* **RS0120521 (OGH):** Für Rechtsverletzungen auf einer Website haftet, wer sie inhaltlich gestaltet und ihre Abrufbarkeit besorgt; wer Verletzer ist, ist hier Eingabe.

## Spannungen

### § 81: Meinungsfreiheit
**Art:** Einschränkung.
**Wortlaut:** § 81 nennt keine Abwägung.
**Rechtsprechung:** RS0115377 lässt das Grundrecht der freien Meinungsäußerung entgegenstehen.
**Modell:** `unterlassung` nimmt das Überwiegen als Eingabe.

### § 81 Abs 1: Wiederholungsgefahr
**Art:** Einschränkung.
**Wortlaut:** Klagen kann, wer „verletzt worden ist oder eine solche Verletzung zu besorgen hat“.
**Rechtsprechung:** RS0037661 (zum Unterlassungsanspruch allgemein) verlangt Wiederholungs- oder Erstbegehungsgefahr.
**Modell:** `unterlassung` rechnet die Gefahr als Eingabe; die bloße vergangene Verletzung genügt nur, solange die Gefahr nicht widerlegt ist.

**Wortlaut**
* Ob § 83 Abs 3 beim Bauwerk auch die Gestattung der Wiederherstellung ausschließt, sagt Satz 2 nicht (er nennt Abtragen, Umbauen, Überlassen). Lesart: ausgeschlossen,
  gestützt auf RS0077646.
* § 81 Abs 1 Satz 2 erklärt Abs 1a für den Unternehmensinhaber sinngemäß anwendbar. Lesart: Wer im Betrieb verletzt und dabei einen Vermittler benutzt, dessen
  Vermittler kann nach Abs 1a belangt werden; das ist der Fall `.vermittler`.
* § 81 und § 82 nennen ein „Ausschließungsrecht“. Ob der Briefschutz (§ 77) ein solches ist, ist aus dem Wortlaut und den gelesenen Rechtssätzen nicht zu entnehmen
  (`ausschliessungsrecht` antwortet offen, Lesart; RS0126873 behandelt § 77 als Persönlichkeitsrecht). Für den Bildnisschutz (§ 78) sagt es RS0077954, für §§ 79 und 80 setzt § 84 die Ansprüche voraus.

**Annahmen:** Ob eine Verletzung vorliegt, ob sie droht, ob die Wiederholungsgefahr weggefallen ist, ob ein Haftungsausschluss nach Art 4 bis 6 der Verordnung (EU)
2022/2065 vorliegt, ob die Abmahnung die Verletzung offenkundig macht, ob ein milderes Mittel bleibt und ob eine Änderung unbefugt war, sind Wertungen.

## Nicht modelliert

* @nicht-modelliert 10001848/p81/abs1a/satz3: Anmerkung zur Aufhebung des Abs 2 ohne Rechtsfolge.
* Art 4 bis 6 der Verordnung (EU) 2022/2065: wann ein Haftungsausschluss vorliegt, ist Eingabe; die Verordnung ist hier nicht gerechnet.
* Urteilsveröffentlichung, Verjährung und einstweilige Verfügung: `UrhG.Durchsetzung`.
* Unterlassung zum Schutz technischer Maßnahmen und Kennzeichnungen: `UrhG.TechnischeMassnahmen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 81, 82, 83, 84 UrhG, OGH RS0037661, RS0077954, RS0077161, RS0129808 | `unterlassung_beispiele`, `klageGegen_beispiele`, `beseitigung_beispiele`, `werkaenderung_beispiele`, `klageberechtigt84_beispiele`

namespace AustrianLawLean.UrhG.Unterlassung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool ja nein offen)
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge folgtWenn ausgeschlossenWenn)

/-- Worin verletzt wird. -/
inductive Recht where
  /-- Ein ausschließliches Verwertungsrecht (§§ 14 bis 18a, 68, 72, 74, 76, 76a, 76d, 76f). -/
  | verwertung
  /-- Urheberschaft, Urheberbezeichnung und Werkschutz (§§ 19 bis 21, entsprechend bei ausübenden Künstlern). -/
  | urheberpersoenlichkeit
  /-- Das Recht des Lichtbildherstellers auf seine Bezeichnung (RS0077161). -/
  | herstellerbezeichnung
  /-- Bildnisschutz (§ 78). -/
  | bildnis
  /-- Briefschutz (§ 77). -/
  | brief
  /-- Nachrichtenschutz (§ 79). -/
  | nachrichten
  /-- Titelschutz (§ 80). -/
  | titel
  /-- Nur ein gesetzlicher Vergütungsanspruch, kein Recht, eine Nutzung zu verbieten. -/
  | nurVerguetung
  deriving DecidableEq, Repr

/-- Gehört das Recht zu denen, auf die §§ 81 und 82 (bei §§ 79 und 80 mit § 84) Ansprüche gründen? Brief: offen. -/
def ausschliessungsrecht : Recht → Wertung
  | .verwertung | .urheberpersoenlichkeit | .herstellerbezeichnung | .bildnis | .nachrichten | .titel => ja
  | .brief => offen
  | .nurVerguetung => nein

/-- § 81 Abs 1 Satz 1: Kann auf Unterlassung geklagt werden? Bei einer bereits geschehenen Verletzung, solange die Wiederholungsgefahr nicht weggefallen ist, sonst wenn
    eine Verletzung unmittelbar droht (RS0037661). `schutzLaeuft`: Das Recht besteht noch.
    @key 10001848/p81/abs1/satz1 -/
def unterlassung (r : Recht) (schutzLaeuft verletztWorden wiederholungsgefahrWeggefallen verletzungDroht meinungsfreiheitUeberwiegt : Wertung) : Anspruchsfolge :=
  folgtWenn (und (ausschliessungsrecht r)
    (und schutzLaeuft (und (oder (und verletztWorden (nicht wiederholungsgefahrWeggefallen)) verletzungDroht) (nicht meinungsfreiheitUeberwiegt))))

/-- Wer beklagt werden soll. -/
inductive Beklagter where
  /-- Wer die Verletzung begeht oder droht. -/
  | verletzer
  /-- Der Inhaber eines Unternehmens für Bedienstete oder Beauftragte (Abs 1 Satz 2). -/
  | unternehmensinhaber (imBetriebDurchHilfsperson : Wertung)
  /-- Wer den Täter bewusst fördert (Gehilfe) oder anstiftet (RS0077265, RS0031329). -/
  | gehilfe (foerdertBewusst : Wertung)
  /-- Ein Vermittler, dessen Dienste der Verletzer benutzt (Abs 1a), auch bei Verletzungen im Betrieb eines Unternehmens. -/
  | vermittler (diensteBenutzt haftungsausschluss abgemahnt sperreUnverhaeltnismaessig : Wertung)
  deriving DecidableEq, Repr

/-- § 81 Abs 1 Satz 2 und Abs 1a: Richtet sich der Anspruch gegen diese Person? `anspruch`: Ergebnis von `unterlassung` gegen den Verletzer. Der Vermittler mit einem
    Haftungsausschluss nach Art 4 bis 6 der Verordnung (EU) 2022/2065 (vor dem 17. Februar 2024: §§ 13 bis 17 ECG) kann erst nach Abmahnung geklagt werden; ohne
    Ausschluss braucht es keine. Bei unverhältnismäßiger Sperre schließt die Abwägung nach 4Ob121/17y den Anspruch aus. Vor dem 22. Juni 2006 ist der Vermittlerfall offen.
    @key 10001848/p81/abs1/satz2
    @key 10001848/p81/abs1a/satz1
    @key 10001848/p81/abs1a/satz2 -/
def klageGegen (anspruch : Anspruchsfolge) (klage : Datum) : Beklagter → Anspruchsfolge
  | .verletzer => anspruch
  | .gehilfe f =>
    match anspruch with
    | .besteht => folgtWenn f
    | a => a
  | .unternehmensinhaber b =>
    match anspruch with
    | .besteht => folgtWenn b
    | a => a
  | .vermittler dienste ausschluss abgemahnt unverhaeltnismaessig =>
    match anspruch with
    | .besteht =>
      if Datum.lt klage ⟨2006, 6, 22⟩ then .offen else
      match und dienste (oder (nicht ausschluss) abgemahnt), unverhaeltnismaessig with
      | .nein, _ => .nichtAusDieser
      | _, .ja => .ausgeschlossen
      | .ja, .nein => .besteht
      | _, _ => .offen
    | a => a

/-- § 82 Abs 1: Kann Beseitigung des gesetzwidrigen Zustands verlangt werden? Verlangt ein Ausschließungsrecht, das noch läuft, und einen noch bestehenden Zustand.
    @key 10001848/p82/abs1 -/
def beseitigung (r : Recht) (schutzLaeuft zustandBesteht : Wertung) : Anspruchsfolge :=
  folgtWenn (und (ausschliessungsrecht r) (und schutzLaeuft zustandBesteht))

/-- § 82 Abs 2 bis 5: Was soll vernichtet oder unbrauchbar gemacht werden? -/
inductive Eingriffssache where
  /-- Vervielfältigungsstücke: rechtswidrig hergestellt oder verbreitet, oder zur widerrechtlichen Verbreitung bestimmt. -/
  | gegenstand (rechtswidrigHergestelltOderVerbreitet zurVerbreitungBestimmt : Wertung)
  /-- Mittel wie Formen, Platten oder Filmstreifen. -/
  | mittel (ausschliesslichOderUeberwiegendZurVervielfaeltigung : Wertung)
  deriving DecidableEq, Repr

/-- Gehört die Sache zu denen des § 82 Abs 2? -/
def Eingriffssache.erfasst : Eingriffssache → Wertung
  | .gegenstand h z => oder h z
  | .mittel m => m

/-- § 82 Abs 2 und 4: Vernichtung oder Unbrauchbarmachung? Nicht, wenn der Zustand auf eine schonendere Art beseitigt werden kann; Werkstücke nicht bloß wegen
    fehlender oder mangelhafter Quellenangabe.
    @key 10001848/p82/abs2
    @key 10001848/p82/abs4/satz1
    @key 10001848/p82/abs4/satz2 -/
def vernichtung (anspruch : Anspruchsfolge) (s : Eingriffssache) (milderesMittel : Wertung) (nurQuellenangabeMangelhaft : Bool) : Anspruchsfolge :=
  match anspruch with
  | .besteht =>
    if nurQuellenangabeMangelhaft && (match s with | .gegenstand _ _ => true | _ => false) then .ausgeschlossen
    else match milderesMittel with
      | .ja => .ausgeschlossen
      | .nein => folgtWenn s.erfasst
      | .offen => if s.erfasst = nein then .nichtAusDieser else .offen
  | a => a

/-- § 82 Abs 3 Satz 1: Bezeichnet das Urteil die Teile, deren Bestand und Gebrauch das Recht des Klägers nicht verletzen? Dieselbe Regel wie im Markenschutz.
    @key 10001848/p82/abs3/satz1 -/
def teileImUrteil (teileUnverletzend : Wertung) (urteilVernichtungOderUnbrauchbarmachung : Bool) : Anspruchsfolge :=
  AustrianLawLean.MarkSchG.Ansprueche.teileImUrteilBezeichnen teileUnverletzend urteilVernichtungOderUnbrauchbarmachung

/-- § 82 Abs 3 Satz 2: Bei der Vollstreckung eines Vernichtungsurteils sind diese Teile auszunehmen, soweit möglich und die Kosten im Voraus bezahlt sind.
    @key 10001848/p82/abs3/satz2 -/
def teileAusnehmen (urteilVernichtungOderUnbrauchbarmachung : Bool) (teileUnverletzend trennungMoeglich : Wertung) (kostenImVorausBezahlt : Bool) : Anspruchsfolge :=
  if !urteilVernichtungOderUnbrauchbarmachung then .nichtAusDieser
  else AustrianLawLean.MarkSchG.Ansprueche.teileAusnehmen teileUnverletzend trennungMoeglich kostenImVorausBezahlt

/-- § 82 Abs 3 Satz 3: Vernichtung statt einer unverhältnismäßig teuren Unbrauchbarmachung, wenn der Verpflichtete nicht im Voraus zahlt.
    @key 10001848/p82/abs3/satz3 -/
def vernichtungStattUnbrauchbarmachung (unbrauchbarmachungAngeordnet : Bool) (unverhaeltnismaessigTeuer : Wertung) (kostenImVorausBezahlt : Bool) : Anspruchsfolge :=
  if !unbrauchbarmachungAngeordnet then .nichtAusDieser
  else AustrianLawLean.MarkSchG.Ansprueche.vernichtungStattUnbrauchbarmachung unverhaeltnismaessigTeuer kostenImVorausBezahlt

/-- § 82 Abs 5: Überlassung gegen eine angemessene, die Herstellungskosten nicht übersteigende Entschädigung (Cent) statt der Vernichtung.
    @key 10001848/p82/abs5 -/
def ueberlassung (vernichtungsanspruch : Anspruchsfolge) (betrag herstellungskosten : Nat) (angemessen : Wertung) : Anspruchsfolge :=
  AustrianLawLean.MarkSchG.Ansprueche.ueberlassungVerlangbar vernichtungsanspruch betrag herstellungskosten angemessen

/-- § 82 Abs 6: Der Beseitigungsanspruch (`anspruch`: Ergebnis von `beseitigung`) richtet sich gegen den Eigentümer der Gegenstände (gegen einen Vermittler mit § 81 Abs 1a,
    siehe `klageGegen`), und nur während der Dauer des verletzten Rechts, solange die Gegenstände vorhanden sind. Wer nur den Auftrag gegeben hat, ist nicht Beklagter
    (RS0077282).
    @key 10001848/p82/abs6/satz1
    @key 10001848/p82/abs6/satz2 -/
def beseitigungGegenEigentuemer (anspruch : Anspruchsfolge) (eigentuemer rechtBesteht gegenstaendeVorhanden : Wertung) : Anspruchsfolge :=
  match anspruch with
  | .besteht => folgtWenn (und eigentuemer (und rechtBesteht gegenstaendeVorhanden))
  | a => a

/-- Welches Werk der bildenden Künste geändert wurde. -/
inductive Kunstwerk where
  /-- Das Urstück eines Werkes der bildenden Künste (nicht der Baukunst). -/
  | urstueck
  /-- Ein Werk der Baukunst. -/
  | bauwerk
  deriving DecidableEq, Repr

/-- Was der Urheber nach einer unbefugten Änderung verlangt. -/
inductive Begehren where
  /-- Kennzeichnung der Änderung als nicht vom Schöpfer, oder Beseitigung oder Berichtigung der Urheberbezeichnung. -/
  | kennzeichnungOderBezeichnung
  /-- Wahrheitsgemäße Urheberbezeichnung auf einem Nachbau. -/
  | bezeichnungAmNachbau
  /-- Die Wiederherstellung gestattet zu bekommen. -/
  | wiederherstellungGestatten
  /-- Unterlassung der Änderung (§ 81). -/
  | unterlassungDerAenderung
  /-- Abtragen, Umbauen oder Überlassen. -/
  | abtragenUmbauenUeberlassen
  deriving DecidableEq, Repr

/-- § 83: Was kann der Urheber bei unbefugter Änderung verlangen? Beim Urstück nur Kennzeichnung oder Berichtigung der Bezeichnung, auf Wahl stattdessen die
    Wiederherstellung, wenn möglich und ohne überwiegende öffentliche oder Eigentümerinteressen. Bei der Baukunst keine Untersagung, kein Abtragen, Umbauen oder
    Überlassen; eine der Maßnahmen des Abs 1 oder die Bezeichnung am Nachbau ist „je nach der Sachlage“ zu treffen.
    @key 10001848/p83/abs1
    @key 10001848/p83/abs2
    @key 10001848/p83/abs3/satz1
    @key 10001848/p83/abs3/satz2
    @key 10001848/p83/abs3/satz3 -/
def werkaenderung (w : Kunstwerk) (b : Begehren) (unbefugtGeaendert wiederherstellungMoeglich ueberwiegendeInteressen sachlageTraegtMassnahme : Wertung) :
    Anspruchsfolge :=
  match w, b with
  | .urstueck, .kennzeichnungOderBezeichnung => folgtWenn unbefugtGeaendert
  | .urstueck, .wiederherstellungGestatten =>
    folgtWenn (und unbefugtGeaendert (und wiederherstellungMoeglich (nicht ueberwiegendeInteressen)))
  | .urstueck, .abtragenUmbauenUeberlassen => ausgeschlossenWenn unbefugtGeaendert
  | .urstueck, .bezeichnungAmNachbau => .nichtAusDieser
  | .urstueck, .unterlassungDerAenderung => .nichtAusDieser
  | .bauwerk, .unterlassungDerAenderung => .ausgeschlossen
  | .bauwerk, .wiederherstellungGestatten => .ausgeschlossen
  | .bauwerk, .abtragenUmbauenUeberlassen => .ausgeschlossen
  | .bauwerk, .kennzeichnungOderBezeichnung => folgtWenn (und unbefugtGeaendert sachlageTraegtMassnahme)
  | .bauwerk, .bezeichnungAmNachbau => folgtWenn (und unbefugtGeaendert sachlageTraegtMassnahme)

/-- Wer nach § 84 klagt. -/
inductive Klaeger84 where
  /-- Der Nachrichtensammler (§ 79). -/
  | nachrichtensammler
  /-- Ein Unternehmer, der mit dem Täter in Wettbewerb steht (§ 79). -/
  | mitbewerber (inWettbewerb : Wertung)
  /-- Eine Vereinigung zur Förderung wirtschaftlicher Interessen von Unternehmern. -/
  | vereinigung (interessenBeruehrt : Wertung)
  /-- Ein Unternehmer, der Stücke des Werkes, dessen Titel verwendet wird, in Verkehr bringt oder das Werk öffentlich vorträgt, aufführt oder vorführt (§ 80). -/
  | verwerterDesWerkes (befasst interessenBeeintraechtigt : Wertung)
  /-- Der Urheber eines urheberrechtlich geschützten Werkes (§ 80). -/
  | urheber (werkGeschuetzt : Wertung)
  deriving DecidableEq, Repr

/-- Welcher Fall des § 84. -/
inductive Fall84 where
  | nachrichten
  | titel
  deriving DecidableEq, Repr

/-- § 84 Abs 1 und 2: Wer ist bei §§ 79 und 80 zur Klage berechtigt? `ja` sagt nur, dass diese Person klagen darf; ob ein Verstoß vorliegt, ist nicht gesagt. Wer in der
    Liste eines Falls nicht steht, ist über § 84 nicht berechtigt.
    @key 10001848/p84/abs1
    @key 10001848/p84/abs2/satz1
    @key 10001848/p84/abs2/satz2 -/
def klageberechtigt84 : Fall84 → Klaeger84 → Wertung
  | .nachrichten, .nachrichtensammler => ja
  | .nachrichten, .mitbewerber w => w
  | .nachrichten, .vereinigung i => i
  | .nachrichten, _ => nein
  | .titel, .vereinigung i => i
  | .titel, .verwerterDesWerkes b i => und b i
  | .titel, .urheber g => g
  | .titel, _ => nein

/-- § 84 Abs 3: Unterliegt ein Eingriffsgegenstand bei §§ 79, 80 dem Beseitigungsanspruch (`anspruch`: Ergebnis von `beseitigung`)? Nur, wenn er zur widerrechtlichen
    Verbreitung bestimmt ist.
    @key 10001848/p84/abs3/satz1 -/
def gegenstandBeseitigbar84 (anspruch : Anspruchsfolge) (zurWiderrechtlichenVerbreitungBestimmt : Wertung) : Anspruchsfolge :=
  match anspruch, zurWiderrechtlichenVerbreitungBestimmt with
  | .besteht, .ja => .besteht
  | .besteht, .nein => .ausgeschlossen
  | .besteht, .offen => .offen
  | .offen, .nein => .ausgeschlossen
  | a, _ => a

/-- § 84 Abs 3 Satz 2: Überlassung nach § 82 Abs 5 gibt es in den Fällen der §§ 79 und 80 nicht.
    @key 10001848/p84/abs3/satz2 -/
def ueberlassung84 (r : Recht) (anspruch : Anspruchsfolge) : Anspruchsfolge :=
  match r with
  | .nachrichten | .titel => .ausgeschlossen
  | _ => anspruch

/-! ## Sätze -/

theorem unterlassung_beispiele :
    unterlassung .verwertung ja ja nein nein nein = .besteht ∧ unterlassung .verwertung ja ja ja nein nein = .nichtAusDieser ∧
    unterlassung .verwertung ja nein nein ja nein = .besteht ∧ unterlassung .verwertung ja nein nein nein nein = .nichtAusDieser ∧
    unterlassung .verwertung nein ja nein ja nein = .nichtAusDieser ∧ unterlassung .bildnis ja ja nein nein nein = .besteht ∧
    unterlassung .brief ja ja nein nein nein = .offen ∧ unterlassung .nurVerguetung ja ja nein ja nein = .nichtAusDieser ∧
    unterlassung .titel ja ja nein nein nein = .besteht ∧ unterlassung .nachrichten ja ja nein nein nein = .besteht ∧
    unterlassung .herstellerbezeichnung ja ja nein nein nein = .besteht ∧ unterlassung .urheberpersoenlichkeit ja ja nein nein nein = .besteht ∧
    unterlassung .verwertung offen ja nein nein nein = .offen ∧
    unterlassung .verwertung ja ja offen nein nein = .offen ∧ unterlassung .verwertung ja ja nein nein ja = .nichtAusDieser ∧
    unterlassung .verwertung ja ja nein nein offen = .offen := by decide

theorem klageGegen_beispiele :
    klageGegen .besteht ⟨2027, 1, 1⟩ .verletzer = .besteht ∧ klageGegen .offen ⟨2027, 1, 1⟩ .verletzer = .offen ∧
    klageGegen .besteht ⟨2027, 1, 1⟩ (.gehilfe ja) = .besteht ∧ klageGegen .besteht ⟨2027, 1, 1⟩ (.gehilfe nein) = .nichtAusDieser ∧
    klageGegen .nichtAusDieser ⟨2027, 1, 1⟩ (.gehilfe ja) = .nichtAusDieser ∧
    klageGegen .besteht ⟨2027, 1, 1⟩ (.unternehmensinhaber ja) = .besteht ∧ klageGegen .besteht ⟨2027, 1, 1⟩ (.unternehmensinhaber nein) = .nichtAusDieser ∧
    klageGegen .nichtAusDieser ⟨2027, 1, 1⟩ (.unternehmensinhaber ja) = .nichtAusDieser ∧
    klageGegen .besteht ⟨2027, 1, 1⟩ (.vermittler ja nein nein nein) = .besteht ∧ klageGegen .besteht ⟨2027, 1, 1⟩ (.vermittler ja ja nein nein) = .nichtAusDieser ∧
    klageGegen .besteht ⟨2027, 1, 1⟩ (.vermittler ja ja ja nein) = .besteht ∧ klageGegen .besteht ⟨2027, 1, 1⟩ (.vermittler nein nein ja nein) = .nichtAusDieser ∧
    klageGegen .besteht ⟨2027, 1, 1⟩ (.vermittler ja offen nein nein) = .offen ∧ klageGegen .nichtAusDieser ⟨2027, 1, 1⟩ (.vermittler ja nein ja nein) = .nichtAusDieser ∧
    klageGegen .besteht ⟨2027, 1, 1⟩ (.vermittler ja nein ja ja) = .ausgeschlossen ∧ klageGegen .besteht ⟨2027, 1, 1⟩ (.vermittler ja nein ja offen) = .offen ∧
    klageGegen .besteht ⟨2006, 6, 21⟩ (.vermittler ja nein ja nein) = .offen ∧ klageGegen .besteht ⟨2006, 6, 22⟩ (.vermittler ja nein ja nein) = .besteht ∧
    klageGegen .nichtAusDieser ⟨2000, 1, 1⟩ (.vermittler ja nein ja nein) = .nichtAusDieser := by decide +kernel

theorem beseitigung_beispiele :
    beseitigung .verwertung ja ja = .besteht ∧ beseitigung .verwertung nein ja = .nichtAusDieser ∧ beseitigung .verwertung ja nein = .nichtAusDieser ∧
    beseitigung .brief ja ja = .offen ∧ beseitigung .nurVerguetung ja ja = .nichtAusDieser ∧
    vernichtung .besteht (.gegenstand ja nein) nein false = .besteht ∧ vernichtung .besteht (.gegenstand nein ja) nein false = .besteht ∧
    vernichtung .besteht (.gegenstand nein nein) nein false = .nichtAusDieser ∧ vernichtung .besteht (.mittel ja) nein false = .besteht ∧
    vernichtung .besteht (.mittel nein) nein false = .nichtAusDieser ∧ vernichtung .besteht (.gegenstand ja ja) ja false = .ausgeschlossen ∧
    vernichtung .besteht (.gegenstand ja ja) offen false = .offen ∧ vernichtung .besteht (.mittel nein) offen false = .nichtAusDieser ∧
    vernichtung .besteht (.gegenstand ja ja) nein true = .ausgeschlossen ∧ vernichtung .besteht (.mittel ja) nein true = .besteht ∧
    vernichtung .offen (.mittel ja) nein false = .offen ∧ vernichtung .nichtAusDieser (.mittel ja) nein false = .nichtAusDieser := by decide

theorem nebenansprueche_beispiele :
    teileImUrteil ja true = .besteht ∧ teileImUrteil ja false = .nichtAusDieser ∧ teileAusnehmen true ja ja true = .besteht ∧ teileAusnehmen true ja ja false = .nichtAusDieser ∧ teileAusnehmen false ja ja true = .nichtAusDieser ∧
    vernichtungStattUnbrauchbarmachung true ja false = .besteht ∧ vernichtungStattUnbrauchbarmachung true ja true = .nichtAusDieser ∧
    vernichtungStattUnbrauchbarmachung false ja false = .nichtAusDieser ∧
    ueberlassung .besteht 1000 1000 ja = .besteht ∧ ueberlassung .besteht 1001 1000 ja = .nichtAusDieser ∧ ueberlassung .nichtAusDieser 1 2 ja = .nichtAusDieser ∧
    beseitigungGegenEigentuemer .besteht ja ja ja = .besteht ∧ beseitigungGegenEigentuemer .besteht nein ja ja = .nichtAusDieser ∧
    beseitigungGegenEigentuemer .besteht ja nein ja = .nichtAusDieser ∧ beseitigungGegenEigentuemer .besteht ja ja nein = .nichtAusDieser ∧
    beseitigungGegenEigentuemer .nichtAusDieser ja ja ja = .nichtAusDieser ∧ beseitigungGegenEigentuemer .offen ja ja ja = .offen := by decide

theorem werkaenderung_beispiele :
    werkaenderung .urstueck .kennzeichnungOderBezeichnung ja nein ja nein = .besteht ∧
    werkaenderung .urstueck .wiederherstellungGestatten ja ja nein nein = .besteht ∧ werkaenderung .urstueck .wiederherstellungGestatten ja ja ja nein = .nichtAusDieser ∧
    werkaenderung .urstueck .wiederherstellungGestatten ja nein nein nein = .nichtAusDieser ∧
    werkaenderung .urstueck .abtragenUmbauenUeberlassen ja ja nein ja = .ausgeschlossen ∧
    werkaenderung .urstueck .bezeichnungAmNachbau ja ja nein ja = .nichtAusDieser ∧ werkaenderung .urstueck .unterlassungDerAenderung ja ja nein ja = .nichtAusDieser ∧
    werkaenderung .bauwerk .unterlassungDerAenderung ja ja nein ja = .ausgeschlossen ∧ werkaenderung .bauwerk .wiederherstellungGestatten ja ja nein ja = .ausgeschlossen ∧
    werkaenderung .bauwerk .abtragenUmbauenUeberlassen ja ja nein ja = .ausgeschlossen ∧
    werkaenderung .bauwerk .kennzeichnungOderBezeichnung ja ja nein ja = .besteht ∧ werkaenderung .bauwerk .bezeichnungAmNachbau ja ja nein nein = .nichtAusDieser ∧
    werkaenderung .bauwerk .bezeichnungAmNachbau nein ja nein ja = .nichtAusDieser ∧
    werkaenderung .bauwerk .kennzeichnungOderBezeichnung nein ja nein ja = .nichtAusDieser ∧ werkaenderung .bauwerk .kennzeichnungOderBezeichnung ja ja nein nein = .nichtAusDieser := by decide

theorem klageberechtigt84_beispiele :
    klageberechtigt84 .nachrichten .nachrichtensammler = ja ∧ klageberechtigt84 .nachrichten (.mitbewerber ja) = ja ∧
    klageberechtigt84 .nachrichten (.vereinigung ja) = ja ∧ klageberechtigt84 .nachrichten (.urheber ja) = nein ∧
    klageberechtigt84 .titel .nachrichtensammler = nein ∧ klageberechtigt84 .titel (.vereinigung nein) = nein ∧
    klageberechtigt84 .titel (.verwerterDesWerkes ja ja) = ja ∧ klageberechtigt84 .titel (.verwerterDesWerkes ja nein) = nein ∧
    klageberechtigt84 .titel (.urheber ja) = ja ∧ klageberechtigt84 .titel (.mitbewerber ja) = nein ∧
    gegenstandBeseitigbar84 .besteht ja = .besteht ∧ gegenstandBeseitigbar84 .besteht nein = .ausgeschlossen ∧ gegenstandBeseitigbar84 .besteht offen = .offen ∧
    gegenstandBeseitigbar84 .offen nein = .ausgeschlossen ∧ gegenstandBeseitigbar84 .offen ja = .offen ∧
    gegenstandBeseitigbar84 .nichtAusDieser ja = .nichtAusDieser ∧
    ueberlassung84 .titel .besteht = .ausgeschlossen ∧ ueberlassung84 .nachrichten .besteht = .ausgeschlossen ∧ ueberlassung84 .verwertung .besteht = .besteht := by decide

end AustrianLawLean.UrhG.Unterlassung
