import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Marke: Anmeldung, Prüfung, Teilung und Priorität (§§ 2, 16, 17, 20, 22 bis 27 MSchG 1970)

Fassung: RIS, MSchG (Gesetzesnummer `10002180`): § 2 (`NOR40209562`), § 16 (`NOR40209568`), § 17 (`NOR40209569`), § 20 (`NOR40152721`), § 22 (`NOR40252857`),
§ 23 (`NOR40194827`), § 23a (`NOR40194830`), § 24 (`NOR40152722`), § 25 (`NOR12041075`), § 26 (`NOR12041076`),
§ 27 (`NOR40059556`).

Zitate:
* **§ 2 Abs 2 und 3 MSchG:** „Für Markenrechte, die für das Gebiet von Österreich auf Grund zwischenstaatlicher Vereinbarungen
  erworben werden, gilt dieses Bundesgesetz sinngemäß. Solche Marken sind außerdem auf Gesetzmäßigkeit (§ 20) zu prüfen.“
  „Markenrechte, die aufgrund der Verordnung (EU) 2017/1001 über die Unionsmarke, ABl. Nr. L 154 vom 16.06.2017 S.1, erworben
  werden, sind aufgrund dieses Bundesgesetzes erworbenen Markenrechten gleichzuhalten, sofern aus unionsrechtlichen Bestimmungen
  betreffend das Markenwesen nichts Gegenteiliges hervorgeht.“
* **§ 16 Abs 2 und 3 MSchG:** „Die Marke muss beim Patentamt schriftlich angemeldet werden. Sofern sie nicht bloß aus Zahlen,
  Buchstaben oder aus Worten besteht und hierfür keine bestimmte Schriftform beansprucht wird, ist eine Wiedergabe der Marke in Form
  von Abbildungen oder als Datei und erforderlichenfalls zusätzlich eine mit der Wiedergabe in Einklang stehende, den
  Schutzgegenstand nicht erweiternde Beschreibung zu überreichen.“ „In der Anmeldung sind die Waren und Dienstleistungen, für die
  Markenschutz beantragt wird, so klar und eindeutig anzugeben (Waren- und Dienstleistungsverzeichnis), dass jedermann allein auf
  dieser Grundlage den beantragten Schutzumfang bestimmen kann.“
* **§ 17 Abs 2 und 2a MSchG (Auszug):** „Beruht die Registrierung auf einem Umwandlungsantrag gemäß Art. 139 der Verordnung (EU)
  2017/1001, so gilt als Tag der Anmeldung im Sinne des Abs. 1 Z 3 der Anmeldetag der Unionsmarke im Sinne des Art. 32 dieser
  Verordnung.“ „Beruht die Registrierung auf einem Umwandlungsantrag gemäß Art. 9quinquies des Protokolls zum Madrider Abkommen über
  die internationale Registrierung von Marken, BGBl. III Nr. 32/1999, so gilt als Tag der Anmeldung im Sinne des Abs. 1 Z 3 das Datum
  der internationalen Registrierung im Sinne des Art. 3 Abs. 4 oder das Datum der Eintragung der territorialen Ausdehnung im Sinne
  des Art. 3ter Abs. 2 des Protokolls.“ „Als Tag der Anmeldung im Sinne des Abs. 1 Z 3 gilt der Tag der Anmeldung, von der die
  Teilung ausgegangen ist“
* **§ 20 MSchG:** „Jede Markenanmeldung ist auf Gesetzmäßigkeit zu prüfen.“ „Ergibt diese Prüfung, dass gegen die Zulässigkeit der
  Registrierung der Marke Bedenken bestehen, so ist der Anmelder aufzufordern, sich binnen einer bestimmten Frist zu äußern. Wird nach
  rechtzeitiger Äußerung oder nach Ablauf der Frist die Unzulässigkeit der Registrierung festgestellt, so ist die Markenanmeldung mit
  Beschluss abzuweisen.“ „Bestehen Bedenken gegen die Zulässigkeit der Registrierung gemäß § 4 Abs. 1 Z 3, 4 oder 5, so ist auf
  Antrag des Anmelders vor der Abweisung mit Beschluss festzustellen, dass das angemeldete Zeichen nur unter den Voraussetzungen des
  § 4 Abs. 2 registrierbar ist; ein solcher Beschluss kann mit Rekurs (§ 37 Abs. 1) angefochten werden.“
* **§ 22 MSchG:** „Auf Antrag hat das Patentamt jedermann schriftlich Auskunft darüber zu geben, ob ein bestimmtes Zeichen Marken,
  deren Waren und Dienstleistungen in die im Antrag bezeichneten Klassen fallen, gleich oder möglicherweise ähnlich ist. Wenn das
  Zeichen eine eingetragene Marke ist, genügt die Angabe der Registernummer. Sofern die hiefür erforderlichen technischen und
  organisatorischen Voraussetzungen gegeben sind, umfasst diese Ähnlichkeitsrecherche auch angemeldete Zeichen, Unionsmarken und
  angemeldete Unionsmarken. Für die Beurteilung des Schutzbereichs der betroffenen Zeichen ist diese Auskunft ohne Belang.“
* **§ 23 MSchG:** „Mit dem Tag der ordnungsgemäßen Anmeldung einer Marke erlangt der Anmelder das Recht der Priorität.“
* **§ 23a MSchG (Auszug):** „Durch eine Teilungserklärung kann der Anmelder einer Marke die Anmeldung oder der Inhaber einer
  registrierten Marke die Registrierung hinsichtlich bestimmter Waren oder Dienstleistungen teilen, die sich weder mit den
  verbleibenden Waren oder Dienstleistungen noch mit jenen anderer Teilungen überschneiden dürfen.“ „Wird die Entrichtung der
  Teilungsgebühr nicht binnen zwei Monaten ab Einreichung der Teilungserklärung veranlasst, so gilt die Teilungserklärung als nicht
  eingebracht. Eine Verlängerung der Frist, eine Weiterbehandlung oder eine Wiedereinsetzung in die Frist zur Entrichtung der
  Teilungsgebühr findet nicht statt.“ „Für registrierte Marken ist vor Ablauf der Widerspruchsfrist (§ 29a Abs. 1) eine
  Teilungserklärung nicht zulässig. Betrifft eine Teilungserklärung Waren oder Dienstleistungen, die Gegenstand eines Widerspruchs
  oder eines Antrages gemäß §§ 30 bis 34, §§ 66 oder 66a sind, wird eine Teilung erst in das Register eingetragen, wenn das
  betreffende Verfahren gemäß § 29b Abs. 6 erledigt oder rechtskräftig entschieden ist.“
* **§ 24 Abs 2, 3 und 5 MSchG (Auszug):** „Dem Anmelder steht innerhalb einer Frist von sechs Monaten nach dem Anmeldetag einer
  früheren Markenanmeldung, die bei einer Anmeldestelle eingereicht wurde, die nicht vom Geltungsbereich einer zwischenstaatlichen
  Vereinbarung über die Anerkennung der Priorität erfaßt ist, für eine dieselbe Marke betreffende spätere Anmeldung im Inland das
  Recht der Priorität der früheren Markenanmeldung zu, wenn eine entsprechende Gegenseitigkeit mit dieser Anmeldestelle durch eine vom
  Bundesminister für wirtschaftliche Angelegenheiten im Bundesgesetzblatt zu verlautbarende Kundmachung festgestellt ist.“ „Die
  Prioritätserklärung ist binnen zwei Monaten nach dem Einlangen der Anmeldung beim Patentamt abzugeben.“ „Wird die
  Prioritätserklärung nicht rechtzeitig abgegeben, werden die Prioritätsbelege nicht rechtzeitig vorgelegt oder wird das Aktenzeichen
  der Anmeldung, deren Priorität in Anspruch genommen wird, nach amtlicher Aufforderung nicht fristgerecht bekanntgegeben, so
  bestimmt sich die Priorität nach dem Tag der Anmeldung im Inland.“
* **§ 27 Abs 1 MSchG:** „Der Schutz hat die Wirkung, daß die Marke vom Tag der Einbringung der mit der Marke gekennzeichneten Waren
  in den Ausstellungsraum an ein Prioritätsrecht genießt, wenn sie innerhalb von drei Monaten nach dem Tag der Schließung der
  Ausstellung beim Patentamt angemeldet wird. Die Anmeldung darf nur die zur Schau gestellten Waren, zu deren Kennzeichnung die Marke
  auf der Ausstellung gebraucht worden ist, umfassen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltung

Stichtag ist jeweils der Tag der Anmeldung oder der Erklärung: §§ 2 und 16, 17 gelten in dieser Fassung seit 14. Jänner 2019, § 23
und § 23a seit 1. September 2017, § 22 seit 1. Juni 2023, §§ 20 und 24 seit 1. Jänner 2014. Für frühere Tage antworten die Funktionen
offen, soweit sie einen Tag bekommen.

## Annahmen

* Die Fristen in Monaten (§ 23a Abs 2, § 24 Abs 2 und 3, § 27 Abs 1) zählen nach Monaten; ob ein Ende auf einem Samstag, Sonntag
  oder Feiertag verschoben wird, ist offen (`Fristfunktion`, Parameter).
* Fristen, deren Lauf zwischen dem 16. März und dem 31. Oktober 2020 endet, beantwortet das Modell nach dem Ende nicht mit nein; ob
  die damaligen Fristunterbrechungen sie erfassten, ist nicht gelesen.
* Ob die Priorität nach einem Abkommen gewahrt ist (Art 4 der Pariser Verbandsübereinkunft), ist nicht gelesen und eine Eingabe.

## Nicht modelliert

* @nicht-modelliert 10002180/p2/abs3/satz2: verweist auf den VIII. Abschnitt (Unionsmarke), der nicht zu diesem Paket gehört
* @nicht-modelliert 10002180/p2/abs3/satz3: Rest desselben Verweissatzes
* @nicht-modelliert 10002180/p16/abs1: Zuständigkeit für die Registerführung
* @nicht-modelliert 10002180/p16/abs2/satz3: Verordnungsermächtigung für Zahl, Format und Beschaffenheit der Darstellungen
* @nicht-modelliert 10002180/p16/abs3/satz2: Auslegungsregel für Oberbegriffe; ob etwas eindeutig vom Wortsinn erfasst ist, ist Tatsachenwertung
* @nicht-modelliert 10002180/p16/abs3/satz3: Verordnungsermächtigung zum Verzeichnis
* @nicht-modelliert 10002180/p16/abs4: Leitlinien für den Verordnungsgeber
* @nicht-modelliert 10002180/p17/abs1/satz1: Einleitung zum Registerinhalt
* @nicht-modelliert 10002180/p17/abs1/z1: Registerinhalt (Marke, Beschreibung)
* @nicht-modelliert 10002180/p17/abs1/z2: Registerinhalt (Nummer)
* @nicht-modelliert 10002180/p17/abs1/z3: Registerinhalt (Tag und Priorität); der Tag selbst wird in `anmeldetagImRegister` gerechnet
* @nicht-modelliert 10002180/p17/abs1/z4: Registerinhalt (Inhaber und Vertreter)
* @nicht-modelliert 10002180/p17/abs1/z5: Registerinhalt (Verzeichnis nach Klassen)
* @nicht-modelliert 10002180/p17/abs1/z6: Registerinhalt (Beginn der Schutzdauer)
* @nicht-modelliert 10002180/p17/abs1/z7: Registerinhalt (Verkehrsgeltungshinweis)
* @nicht-modelliert 10002180/p17/abs2/satz1: Hinweis im Register bei Umwandlung
* @nicht-modelliert 10002180/p17/abs2/satz2: Einleitung zu den Z 1 und 2
* @nicht-modelliert 10002180/p17/abs2/z1/satz2: Eintrag eines Zeitrangs im Register
* @nicht-modelliert 10002180/p17/abs2/z2/satz2: Eintrag eines Zeitrangs im Register
* @nicht-modelliert 10002180/p17/abs2a/satz1: Hinweis und Aktenzeichen im Register
* @nicht-modelliert 10002180/p17/abs3/satz1: Schreibweise der Eintragung
* @nicht-modelliert 10002180/p17/abs3/satz2: Art der Eintragung einer Datei
* @nicht-modelliert 10002180/p17/abs4/satz1: amtliche Bestätigung
* @nicht-modelliert 10002180/p17/abs4/satz2: Umfang der Bestätigung
* @nicht-modelliert 10002180/p17/abs5: Veröffentlichung, Amtsorganisation
* @nicht-modelliert 10002180/p17/abs6/satz1: Einsicht in das Register steht jedermann offen, ohne Voraussetzung
* @nicht-modelliert 10002180/p17/abs6/satz2: beglaubigte Abschrift auf Verlangen
* @nicht-modelliert 10002180/p22/t1/satz4: Klarstellung, dass die Auskunft den Schutzbereich nicht berührt
* @nicht-modelliert 10002180/p22/t1/satz5: Form der Auskunft
* @nicht-modelliert 10002180/p23a/abs1/satz2: sinngemäße Geltung der Klarheit des Verzeichnisses (§ 16 Abs 3)
* @nicht-modelliert 10002180/p23a/abs3: sinngemäße Geltung der Anmeldevorschriften
* @nicht-modelliert 10002180/p23a/abs4/satz2: Übernahme von Registereintragungen bei der Teilung
* @nicht-modelliert 10002180/p24/abs4/satz2: Verordnungsermächtigung zu den Prioritätsbelegen
* @nicht-modelliert 10002180/p25/abs2/satz2: Fundstellenangabe ohne Regelungsinhalt
* @nicht-modelliert 10002180/p26/abs2/satz1: Antragsrecht der Ausstellungsleitung
* @nicht-modelliert 10002180/p26/abs2/satz2: Inhalt des Ansuchens
* @nicht-modelliert 10002180/p26/abs4: Verlautbarung der Zuerkennung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 16, 17, 20, 22 bis 27 MSchG 1970 | `verspaetete_prioritaetserklaerung_zaehlt_der_anmeldetag`, `ausstellungsprioritaet_nur_mit_zuerkennung`, `abweisung_erst_nach_aufforderung`

namespace AustrianLawLean.MarkSchG.Anmeldung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.Grundlagen.Fristende (Fristfunktion Ende Fristkalender argKalender)

/-- Beginn der heutigen Fassung von §§ 2, 16 und 17. -/
def fassung2019 : Datum := ⟨2019, 1, 14⟩
/-- Beginn der Fassung von §§ 23 und 23a. -/
def fassung2017 : Datum := ⟨2017, 9, 1⟩
/-- Beginn der Fassung von § 22. -/
def fassung2023 : Datum := ⟨2023, 6, 1⟩
/-- Beginn der Fassung von §§ 20 und 24. -/
def fassung2014 : Datum := ⟨2014, 1, 1⟩

/-- Fristende in Monaten: `monate` Monate nach dem Tag `ab`, mit der Regel `f` im Kalender `k`. -/
def monatsFrist (f : Fristfunktion) (k : Fristkalender) (ab : Datum) (monate : Nat) : Ende :=
  f.ende k (ab.plusMonate monate).toTag

/-- Ist eine Handlung am Tag `am` innerhalb der Monatsfrist? Nach dem Ende einer Frist, die in die Zeit vom 16. März bis 31. Oktober
    2020 fällt, offen statt nein (Kopf). -/
def inMonatsFrist (f : Fristfunktion) (k : Fristkalender) (ab am : Datum) (monate : Nat) : Wertung :=
  let e := ab.plusMonate monate
  match (monatsFrist f k ab monate).rechtzeitig am.toTag with
  | .nein => if Datum.le ⟨2020, 3, 16⟩ e && Datum.le e ⟨2020, 10, 31⟩ then .offen else .nein
  | w => w

/-! ## Unionsmarken und internationale Marken (§ 2 Abs 2 und 3) -/

/-- § 2 Abs 2 Satz 1 und 2: Marken aus zwischenstaatlichen Vereinbarungen: das Gesetz gilt sinngemäß, und sie sind außerdem auf
    Gesetzmäßigkeit (§ 20) zu prüfen. `true` heißt: zu prüfen.
    @key 10002180/p2/abs2/satz1
    @key 10002180/p2/abs2/satz2
    @key 10002180/p20/abs1 -/
def gesetzmaessigkeitZuPruefen (nationaleAnmeldung ausZwischenstaatlicherVereinbarung : Bool) : Bool :=
  nationaleAnmeldung || ausZwischenstaatlicherVereinbarung

/-- § 2 Abs 3 Satz 1: Ist eine Unionsmarke einer nach diesem Gesetz erworbenen gleichzuhalten? Ja, außer Unionsrecht sagt
    Gegenteiliges; `gegenteil` als Wertung.
    @key 10002180/p2/abs3/satz1 -/
def unionsmarkeGleichgehalten (tag : Datum) (istUnionsmarke : Bool) (gegenteil : Wertung) : Wertung :=
  if Datum.lt tag fassung2019 || !istUnionsmarke then .offen else nicht gegenteil

/-! ## Anmeldung (§ 16) -/

/-- § 16 Abs 2 Satz 2: Muss eine Wiedergabe als Abbildung oder Datei überreicht werden? Nicht, wenn die Marke nur aus Zahlen,
    Buchstaben oder Worten besteht und keine bestimmte Schriftform beansprucht wird. -/
def wiedergabeNoetig (nurZahlenBuchstabenWorte bestimmteSchriftform : Bool) : Bool :=
  !(nurZahlenBuchstabenWorte && !bestimmteSchriftform)

/-- Die Anmeldeunterlagen. -/
structure Unterlagen where
  schriftlich : Bool
  nurZahlenBuchstabenWorte : Bool
  bestimmteSchriftform : Bool
  wiedergabe : Bool
  /-- Eine Beschreibung ist im Einzelfall erforderlich. § 16 Abs 2 Satz 2 verlangt sie nur neben der Wiedergabe; bei reinen Zahlen-,
      Buchstaben- oder Wortmarken ohne beanspruchte Schriftform zählt das Feld nicht. -/
  beschreibungErforderlich : Bool
  beschreibung : Bool
  /-- Die Beschreibung steht im Einklang mit der Wiedergabe und erweitert den Schutzgegenstand nicht. -/
  beschreibungPasst : Wertung
  /-- Das Waren- und Dienstleistungsverzeichnis ist so klar, dass jedermann den Schutzumfang bestimmen kann. -/
  verzeichnisKlar : Wertung
  deriving DecidableEq, Repr

/-- § 16 Abs 2 und 3 Satz 1: Genügt die Anmeldung diesen Anforderungen? `ja` heißt nur, dass diese Anforderungen erfüllt sind.
    @key 10002180/p16/abs2/satz1
    @key 10002180/p16/abs2/satz2
    @key 10002180/p16/abs3/satz1 -/
def anmeldungEntspricht (tag : Datum) (u : Unterlagen) : Wertung :=
  if Datum.lt tag fassung2019 then .offen
  else
    let form := u.schriftlich &&
      (!(wiedergabeNoetig u.nurZahlenBuchstabenWorte u.bestimmteSchriftform) || u.wiedergabe) &&
      (!(wiedergabeNoetig u.nurZahlenBuchstabenWorte u.bestimmteSchriftform && u.beschreibungErforderlich) || u.beschreibung)
    let passt : Wertung :=
      if wiedergabeNoetig u.nurZahlenBuchstabenWorte u.bestimmteSchriftform && u.beschreibung then u.beschreibungPasst else .ja
    und (ofBool form) (und passt u.verzeichnisKlar)

/-! ## Anmeldetag im Register (§ 17) und Priorität (§ 23) -/

/-- Woraus die Registrierung entstanden ist. -/
inductive Herkunft where
  /-- Gewöhnliche nationale Anmeldung. -/
  | national
  /-- Umwandlung einer Unionsmarke (Art 139 VO (EU) 2017/1001). -/
  | umwandlungUnionsmarke
  /-- Umwandlung einer internationalen Registrierung (Art 9quinquies Madrider Protokoll). -/
  | umwandlungInternational
  /-- Teilung. -/
  | teilung
  deriving DecidableEq, Repr

/-- § 17 Abs 2 Z 1, Z 2 und Abs 2a, § 23: Welcher Tag gilt als Anmeldetag? Bei nationaler Anmeldung der Tag der ordnungsgemäßen
    Anmeldung; sonst der Tag der Unionsmarke, der internationalen Registrierung (oder Ausdehnung) beziehungsweise der
    Ausgangsanmeldung. `frueher` ist dieser übernommene Tag.
    @key 10002180/p17/abs2/z1/satz1
    @key 10002180/p17/abs2/z2/satz1
    @key 10002180/p17/abs2a/satz2
    @key 10002180/p23/t1 -/
def anmeldetagImRegister (h : Herkunft) (eingang frueher : Datum) : Datum :=
  match h with
  | .national => eingang
  | .umwandlungUnionsmarke | .umwandlungInternational | .teilung => frueher

/-! ## Prüfung (§ 20) -/

/-- Stand des Prüfverfahrens nach § 20. -/
inductive Pruefung where
  /-- Keine Bedenken: die Registrierung scheitert nicht an § 20. -/
  | keineBedenken
  /-- Anmelder ist zur Äußerung aufzufordern. -/
  | aufzufordern
  /-- Frist läuft noch. -/
  | wartenAufAeusserung
  /-- Die Anmeldung ist mit Beschluss abzuweisen. -/
  | abzuweisen
  /-- Nach Äußerung oder Fristablauf nicht als unzulässig festgestellt: keine Abweisung nach Abs 2. -/
  | keineAbweisung
  /-- Noch offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 20 Abs 2: der Weg zur Abweisung. `bedenken`: Bedenken gegen die Zulässigkeit; `aufgefordert`: der Anmelder wurde zur Äußerung
    binnen Frist aufgefordert; `aeusserungOderFristende`: er hat sich rechtzeitig geäußert oder die Frist ist abgelaufen;
    `unzulaessig`: die Unzulässigkeit wird festgestellt.
    @key 10002180/p20/abs2/satz1
    @key 10002180/p20/abs2/satz2 -/
def pruefstand (bedenken : Wertung) (aufgefordert aeusserungOderFristende : Bool) (unzulaessig : Wertung) : Pruefung :=
  match bedenken with
  | .nein => .keineBedenken
  | .offen => .offen
  | .ja =>
    if !aufgefordert then .aufzufordern
    else if !aeusserungOderFristende then .wartenAufAeusserung
    else match unzulaessig with
      | .ja => .abzuweisen
      | .nein => .keineAbweisung
      | .offen => .offen

/-- Abgewiesen wird erst nach Aufforderung und nach Äußerung oder Fristablauf. -/
theorem abweisung_erst_nach_aufforderung (b u : Wertung) (a f : Bool) (h : pruefstand b a f u = .abzuweisen) :
    a = true ∧ f = true := by
  cases b <;> cases u <;> cases a <;> cases f <;> simp_all [pruefstand]

/-- § 20 Abs 3: Muss vor der Abweisung mit (anfechtbarem) Beschluss festgestellt werden, dass nur Verkehrsgeltung hilft? Wenn die
    Bedenken aus § 4 Abs 1 Z 3, 4 oder 5 kommen und der Anmelder es beantragt.
    @key 10002180/p20/abs3 -/
def feststellungsbeschlussNoetig (bedenkenAusZ345 : Wertung) (antrag : Bool) : Wertung :=
  und bedenkenAusZ345 (ofBool antrag)

/-! ## Ähnlichkeitsrecherche (§ 22) -/

/-- Art der Marke, nach der gesucht wird. -/
inductive Suchgegenstand where
  /-- Eingetragene nationale Marken. -/
  | eingetrageneMarke
  /-- Angemeldete Zeichen, Unionsmarken, angemeldete Unionsmarken. -/
  | angemeldetOderUnion
  deriving DecidableEq, Repr

/-- § 22 Satz 1 und 3: Umfasst die Auskunft diese Zeichen? Eingetragene Marken immer (in den bezeichneten Klassen), angemeldete
    Zeichen und Unionsmarken nur, wenn die technischen und organisatorischen Voraussetzungen gegeben sind.
    @key 10002180/p22/t1/satz1
    @key 10002180/p22/t1/satz3 -/
def rechercheUmfasst (tag : Datum) (g : Suchgegenstand) (technischMoeglich : Wertung) : Wertung :=
  if Datum.lt tag fassung2023 then .offen
  else match g with
    | .eingetrageneMarke => .ja
    | .angemeldetOderUnion => technischMoeglich

/-- § 22 Satz 2: Genügt die Registernummer als Angabe des Zeichens? Nur bei eingetragener Marke; sonst sagt Satz 2 nichts.
    @key 10002180/p22/t1/satz2 -/
def registernummerGenuegt (eingetrageneMarke : Bool) : Wertung := if eingetrageneMarke then .ja else .offen

/-! ## Teilung (§ 23a) -/

/-- § 23a Abs 1 Satz 1: Dürfen diese Teile gebildet werden? Die abzuteilenden Waren dürfen sich weder mit den verbleibenden noch mit
    anderen Teilungen überschneiden. Waren als Liste von Nummern.
    @key 10002180/p23a/abs1/satz1 -/
def teilungUeberschneidungsfrei (teil rest andereTeile : List Nat) : Bool :=
  !teil.isEmpty && teil.all (fun w => !rest.contains w && !andereTeile.contains w)

/-- § 23a Abs 2: Gilt die Teilungserklärung als eingebracht? Die Gebühr muss binnen zwei Monaten ab Einreichung veranlasst werden
    (§ 23a Abs 2 Satz 2: keine Verlängerung, Weiterbehandlung oder Wiedereinsetzung). `gezahltAm` ist `none`, wenn nichts veranlasst ist.
    @key 10002180/p23a/abs2/satz1
    @key 10002180/p23a/abs2/satz2 -/
def teilungEingebracht (f : Fristfunktion) (k : Fristkalender) (eingereicht : Datum) (gezahltAm : Option Datum) (heute : Datum) :
    Wertung :=
  if Datum.lt eingereicht fassung2017 then .offen
  else match gezahltAm with
    | some g => inMonatsFrist f k eingereicht g 2
    | none => if inMonatsFrist f k eingereicht heute 2 == .nein then .nein else .offen

/-- Was § 23a Abs 4 und 5 für die Teilung einer **registrierten** Marke ergibt. -/
inductive Teilungsstand where
  /-- Vor Ablauf der Widerspruchsfrist ist die Erklärung nicht zulässig (Abs 5 Satz 1). -/
  | erklaerungUnzulaessig
  /-- Die Erklärung ist möglich, die Eintragung wartet auf die Erledigung des Streits (Abs 5 Satz 2). -/
  | eintragungAufgeschoben
  /-- Abs 5 steht nicht entgegen. Gebühr (Abs 2) und überschneidungsfreie Teile (Abs 1) sind damit nicht geprüft. -/
  | keinHindernisAusAbs5
  deriving DecidableEq, Repr

/-- § 23a Abs 5: `imStreit`: die abzuteilenden Waren sind Gegenstand eines Widerspruchs oder eines Antrags nach §§ 30 bis 34, 66,
    66a; `streitErledigt`: erledigt nach § 29b Abs 6 oder rechtskräftig entschieden. Wirksam wird die Teilung erst mit der Eintragung
    (Abs 4 Satz 1).
    @key 10002180/p23a/abs4/satz1
    @key 10002180/p23a/abs5/satz1
    @key 10002180/p23a/abs5/satz2 -/
def teilungsstand (widerspruchsfristAbgelaufen imStreit streitErledigt : Bool) : Teilungsstand :=
  if !widerspruchsfristAbgelaufen then .erklaerungUnzulaessig
  else if imStreit && !streitErledigt then .eintragungAufgeschoben
  else .keinHindernisAusAbs5

/-! ## Priorität (§ 24) -/

/-- Die Art der früheren Anmeldung. -/
inductive Grundlage where
  /-- Zwischenstaatliche Vereinbarung; `nachAbkommenGewahrt`: die Frist des Abkommens ist gewahrt. -/
  | abkommen (nachAbkommenGewahrt : Wertung)
  /-- Anmeldestelle außerhalb der Vereinbarungen, mit kundgemachter Gegenseitigkeit oder nicht; `dieselbeMarke`: die spätere
      Anmeldung betrifft dieselbe Marke (§ 24 Abs 2 Satz 1). -/
  | gegenseitigkeit (kundgemacht : Bool) (dieselbeMarke : Wertung)
  deriving DecidableEq, Repr

/-- Die Prioritätsbeanspruchung. -/
structure Anspruch where
  grundlage : Grundlage
  /-- Tag der früheren Anmeldung. -/
  frueher : Datum
  /-- Die Prioritätserklärung wurde ausdrücklich mit Tag und Land abgegeben (§ 24 Abs 1). -/
  mitTagUndLand : Bool
  /-- Tag der Prioritätserklärung. -/
  erklaertAm : Datum
  /-- Das Aktenzeichen ist angeführt oder nach Aufforderung rechtzeitig bekannt gegeben. -/
  aktenzeichenBekannt : Wertung
  /-- Das Recht ist, wo es darauf ankommt, nachgewiesen (Belege rechtzeitig). -/
  belegeVorgelegt : Wertung
  deriving DecidableEq, Repr

/-- § 24: Welcher Prioritätstag gilt für die Anmeldung vom Tag `anmeldung` mit dem Anspruch `a`? `some` der Tag; `none`: offen. Fehlt
    eine Voraussetzung, gilt der Anmeldetag (Abs 5). Bei Gegenseitigkeit muss die Anmeldung innerhalb von sechs Monaten nach der
    früheren erfolgen (Abs 2) und dieselbe Marke betreffen. Die Erklärung ist binnen zwei Monaten nach Einlangen abzugeben (Abs 3).
    Offen auch, wenn die ‚frühere‘ Anmeldung nach dem Anmeldetag liegt oder die Erklärung davor (unmögliche Eingaben); ein Tag gleich
    dem Anmeldetag ist nicht als unmöglich behandelt (Art 4 der Pariser Verbandsübereinkunft nicht gelesen). Bei Abkommen enthält
    `nachAbkommenGewahrt` dessen Voraussetzungen.
    @key 10002180/p24/abs1/satz1
    @key 10002180/p24/abs1/satz2
    @key 10002180/p24/abs1/satz3
    @key 10002180/p24/abs2/satz1
    @key 10002180/p24/abs2/satz2
    @key 10002180/p24/abs3/satz1
    @key 10002180/p24/abs4/satz1
    @key 10002180/p24/abs5 -/
def prioritaetstag (f : Fristfunktion) (k : Fristkalender) (anmeldung : Datum) (a : Anspruch) : Option Datum :=
  if Datum.lt anmeldung fassung2014 || Datum.lt anmeldung a.frueher || Datum.lt a.erklaertAm anmeldung then none
  else
    let grund : Wertung :=
      match a.grundlage with
      | .abkommen w => w
      | .gegenseitigkeit kundgemacht dieselbe => und (ofBool kundgemacht) (und dieselbe (inMonatsFrist f k a.frueher anmeldung 6))
    let alles := und grund (und (ofBool a.mitTagUndLand)
      (und (inMonatsFrist f k anmeldung a.erklaertAm 2) (und a.aktenzeichenBekannt a.belegeVorgelegt)))
    match alles with
    | .ja => some a.frueher
    | .nein => some anmeldung
    | .offen => none

/-- Kommt die Prioritätserklärung mehr als zwei Monate nach der Anmeldung (Regel und Kalender beliebig entschieden), gilt der
    Anmeldetag. -/
theorem verspaetete_prioritaetserklaerung_zaehlt_der_anmeldetag (f : Fristfunktion) (k : Fristkalender) (anm : Datum) (a : Anspruch)
    (h : Datum.lt anm fassung2014 = false) (h1 : Datum.lt anm a.frueher = false) (h2 : Datum.lt a.erklaertAm anm = false)
    (hs : inMonatsFrist f k anm a.erklaertAm 2 = .nein) :
    prioritaetstag f k anm a = some anm := by
  unfold prioritaetstag
  simp only [h, h1, h2, Bool.or_self, Bool.false_eq_true, ite_false, hs]
  generalize (match a.grundlage with
    | .abkommen w => w
    | .gegenseitigkeit kundgemacht dieselbe =>
      und (ofBool kundgemacht) (und dieselbe (inMonatsFrist f k a.frueher anm 6))) = g
  cases g <;> cases a.mitTagUndLand <;> cases a.aktenzeichenBekannt <;> cases a.belegeVorgelegt <;> rfl

/-- § 24 Abs 3 Satz 2: Die Berichtigung der Prioritätserklärung kann nur innerhalb der Zweimonatsfrist beantragt werden.
    @key 10002180/p24/abs3/satz2 -/
def berichtigungMoeglich (f : Fristfunktion) (k : Fristkalender) (anmeldung antragAm : Datum) : Wertung :=
  if Datum.lt anmeldung fassung2014 then .offen else inMonatsFrist f k anmeldung antragAm 2

/-! ## Ausstellungspriorität (§§ 25 bis 27) -/

/-- § 26 Abs 3: Ist dem Ansuchen der Ausstellungsleitung stattzugeben? Ja, wenn zwischenstaatlich geboten oder durch die
    wirtschaftliche Bedeutung gerechtfertigt; sonst ist das offen (Abs 3 verbietet die Zuerkennung nicht ausdrücklich).
    @key 10002180/p26/abs3 -/
def zuerkennungGeboten (vertraglichGeboten wirtschaftlichGerechtfertigt : Wertung) : Wertung :=
  if oder vertraglichGeboten wirtschaftlichGerechtfertigt == .ja then .ja else .offen

/-- Die Ausstellungslage. -/
structure Ausstellung where
  /-- Die Marke wurde auf der Ausstellung (auch Muster- oder Warenmesse) zur Kennzeichnung ausgestellter Waren benutzt. -/
  markeAufWarenBenutzt : Bool
  /-- Der Bundesminister hat der Ausstellung die Begünstigung zuerkannt (§ 26 Abs 1). -/
  beguenstigungZuerkannt : Bool
  /-- Tag der Einbringung der Waren in den Ausstellungsraum. -/
  einbringung : Datum
  /-- Tag der Schließung der Ausstellung. -/
  schliessung : Datum
  /-- Die Anmeldung umfasst nur die ausgestellten Waren. -/
  nurAusgestellteWaren : Bool
  /-- Das Prioritätsrecht ist ausdrücklich in Anspruch genommen (mit Ausstellung und Einbringungstag). -/
  ausdruecklichBeansprucht : Bool
  /-- Tag der Prioritätserklärung. -/
  erklaertAm : Datum
  /-- Darstellung der Marke und Bestätigung der Ausstellungsleitung sind vorgelegt. -/
  belegeVorgelegt : Wertung
  deriving DecidableEq, Repr

/-- §§ 25 bis 27: der Prioritätstag bei Ausstellungsschutz. Voraussetzungen: Benutzung an ausgestellten Waren, Zuerkennung,
    Anmeldung innerhalb von drei Monaten nach Schließung und nur für die ausgestellten Waren, ausdrückliche Erklärung (binnen zwei
    Monaten nach der Anmeldung, § 27 Abs 3 mit § 24 Abs 3) und Belege. Fehlt etwas, gilt der Anmeldetag; `none`: offen. Offen ist auch
    eine Anmeldung am oder vor dem Tag der Schließung (§ 27 Abs 1: „nach dem Tag der Schließung“; ob sie vorher genügt, ist dem Wortlaut
    nicht sicher zu entnehmen) sowie unmögliche Eingaben: Einbringung nach der Schließung oder nach der Anmeldung, Erklärung vor der
    Anmeldung.
    @key 10002180/p25/abs1
    @key 10002180/p25/abs2/satz1
    @key 10002180/p26/abs1
    @key 10002180/p27/abs1/satz1
    @key 10002180/p27/abs1/satz2
    @key 10002180/p27/abs3/satz1
    @key 10002180/p27/abs3/satz2
    @key 10002180/p27/abs3/satz3
    @key 10002180/p27/abs4
    @key 10002180/p27/abs5 -/
def ausstellungsPrioritaetstag (f : Fristfunktion) (k : Fristkalender) (anmeldung : Datum) (a : Ausstellung) : Option Datum :=
  if Datum.lt anmeldung fassung2014 || Datum.lt a.schliessung a.einbringung || Datum.lt anmeldung a.einbringung ||
      Datum.lt a.erklaertAm anmeldung then none
  else
    let fenster : Wertung := if Datum.le anmeldung a.schliessung then .offen else inMonatsFrist f k a.schliessung anmeldung 3
    let alles := und (ofBool (a.markeAufWarenBenutzt && a.beguenstigungZuerkannt && a.nurAusgestellteWaren &&
        a.ausdruecklichBeansprucht))
      (und fenster (und (inMonatsFrist f k anmeldung a.erklaertAm 2) a.belegeVorgelegt))
    match alles with
    | .ja => some a.einbringung
    | .nein => some anmeldung
    | .offen => none

/-- Ohne Zuerkennung gilt nie der Tag der Einbringung, sondern der Anmeldetag. -/
theorem ausstellungsprioritaet_nur_mit_zuerkennung (f : Fristfunktion) (k : Fristkalender) (anm : Datum) (a : Ausstellung)
    (h : Datum.lt anm fassung2014 = false) (h1 : Datum.lt a.schliessung a.einbringung = false)
    (h2 : Datum.lt anm a.einbringung = false) (h3 : Datum.lt a.erklaertAm anm = false) (hz : a.beguenstigungZuerkannt = false) :
    ausstellungsPrioritaetstag f k anm a = some anm := by
  unfold ausstellungsPrioritaetstag
  simp [h, h1, h2, h3, hz, ofBool, und]

/-- § 27 Abs 2: Werden gleiche oder ähnliche Waren, die mit gleichen oder ähnlichen Marken gekennzeichnet sind, gleichzeitig in den
    Ausstellungsraum eingebracht, hat die zuerst angemeldete Marke den Vorrang. `ja`: die erste geht vor; `nein`: die zweite ist früher
    angemeldet; offen bei gleichem Anmeldetag und wenn die Voraussetzungen nicht feststehen (dann regelt Abs 2 den Vorrang nicht).
    @key 10002180/p27/abs2 -/
def erstereHatVorrang (warenGleichOderAehnlich markenGleichOderAehnlich gleichzeitigEingebracht : Wertung)
    (ersteAnmeldung zweiteAnmeldung : Datum) : Wertung :=
  if und warenGleichOderAehnlich (und markenGleichOderAehnlich gleichzeitigEingebracht) != .ja then .offen
  else if Datum.lt ersteAnmeldung zweiteAnmeldung then .ja
  else if Datum.lt zweiteAnmeldung ersteAnmeldung then .nein
  else .offen

/-! ## Beispiele -/

/-- Unionsmarke, Zwischenstaatliches, Unterlagen. -/
example :
    let t : Datum := ⟨2027, 1, 4⟩
    let u : Unterlagen := ⟨true, true, false, false, false, false, .ja, .ja⟩
    gesetzmaessigkeitZuPruefen true false = true ∧ gesetzmaessigkeitZuPruefen false true = true ∧
    gesetzmaessigkeitZuPruefen false false = false ∧
    unionsmarkeGleichgehalten t true .nein = .ja ∧ unionsmarkeGleichgehalten t true .ja = .nein ∧
    unionsmarkeGleichgehalten t false .nein = .offen ∧ unionsmarkeGleichgehalten ⟨2019, 1, 13⟩ true .nein = .offen ∧
    unionsmarkeGleichgehalten fassung2019 true .nein = .ja ∧
    anmeldungEntspricht t u = .ja ∧ anmeldungEntspricht t { u with schriftlich := false } = .nein ∧
    anmeldungEntspricht t { u with bestimmteSchriftform := true } = .nein ∧
    anmeldungEntspricht t { u with bestimmteSchriftform := true, wiedergabe := true } = .ja ∧
    anmeldungEntspricht t { u with nurZahlenBuchstabenWorte := false } = .nein ∧
    anmeldungEntspricht t { u with beschreibungErforderlich := true } = .ja ∧
    anmeldungEntspricht t { u with beschreibungErforderlich := true, beschreibung := true, beschreibungPasst := .nein } = .ja ∧
    anmeldungEntspricht t { u with nurZahlenBuchstabenWorte := false, wiedergabe := true, beschreibungErforderlich := true } = .nein ∧
    anmeldungEntspricht t
      { u with nurZahlenBuchstabenWorte := false, wiedergabe := true, beschreibungErforderlich := true, beschreibung := true } = .ja ∧
    anmeldungEntspricht t { u with
      nurZahlenBuchstabenWorte := false, wiedergabe := true, beschreibungErforderlich := true, beschreibung := true,
      beschreibungPasst := .nein } = .nein ∧
    anmeldungEntspricht t { u with nurZahlenBuchstabenWorte := false, wiedergabe := true, beschreibung := true, beschreibungPasst := .nein }
      = .nein ∧
    anmeldungEntspricht t { u with beschreibungPasst := .nein } = .ja ∧
    anmeldungEntspricht t { u with verzeichnisKlar := .nein } = .nein ∧
    anmeldungEntspricht t { u with verzeichnisKlar := .offen } = .offen ∧
    anmeldungEntspricht ⟨2019, 1, 13⟩ u = .offen ∧ anmeldungEntspricht fassung2019 u = .ja ∧
    anmeldetagImRegister .national ⟨2026, 5, 4⟩ ⟨2020, 1, 1⟩ = ⟨2026, 5, 4⟩ ∧
    anmeldetagImRegister .teilung ⟨2026, 5, 4⟩ ⟨2020, 1, 1⟩ = ⟨2020, 1, 1⟩ ∧
    anmeldetagImRegister .umwandlungUnionsmarke ⟨2026, 5, 4⟩ ⟨2020, 1, 1⟩ = ⟨2020, 1, 1⟩ ∧
    anmeldetagImRegister .umwandlungInternational ⟨2026, 5, 4⟩ ⟨2020, 1, 1⟩ = ⟨2020, 1, 1⟩ := by decide

/-- Prüfung, Recherche, Teilung. -/
example :
    let t : Datum := ⟨2027, 1, 4⟩
    pruefstand .nein false false .ja = .keineBedenken ∧ pruefstand .offen true true .ja = .offen ∧
    pruefstand .ja false false .ja = .aufzufordern ∧ pruefstand .ja true false .ja = .wartenAufAeusserung ∧
    pruefstand .ja true true .ja = .abzuweisen ∧ pruefstand .ja true true .nein = .keineAbweisung ∧
    pruefstand .ja true true .offen = .offen ∧
    feststellungsbeschlussNoetig .ja true = .ja ∧ feststellungsbeschlussNoetig .ja false = .nein ∧
    feststellungsbeschlussNoetig .nein true = .nein ∧ feststellungsbeschlussNoetig .offen true = .offen ∧
    rechercheUmfasst t .eingetrageneMarke .nein = .ja ∧ rechercheUmfasst t .angemeldetOderUnion .nein = .nein ∧
    rechercheUmfasst t .angemeldetOderUnion .ja = .ja ∧ rechercheUmfasst ⟨2023, 5, 31⟩ .eingetrageneMarke .ja = .offen ∧
    rechercheUmfasst fassung2023 .eingetrageneMarke .ja = .ja ∧
    registernummerGenuegt true = .ja ∧ registernummerGenuegt false = .offen ∧
    teilungUeberschneidungsfrei [35] [9, 42] [25] = true ∧ teilungUeberschneidungsfrei [35] [35] [] = false ∧
    teilungUeberschneidungsfrei [35] [] [35] = false ∧ teilungUeberschneidungsfrei [] [9] [] = false ∧
    teilungsstand true false false = .keinHindernisAusAbs5 ∧ teilungsstand false false false = .erklaerungUnzulaessig ∧
    teilungsstand false true true = .erklaerungUnzulaessig ∧ teilungsstand true true false = .eintragungAufgeschoben ∧
    teilungsstand true true true = .keinHindernisAusAbs5 := by decide

/-- Zweimonatsfrist der Teilungsgebühr: am letzten Tag ja, am Tag danach nein; ohne Zahlung erst nach Ablauf nein. -/
example :
    let f : Fristfunktion := .handlung .keine
    teilungEingebracht f argKalender ⟨2026, 3, 4⟩ (some ⟨2026, 5, 4⟩) ⟨2026, 6, 1⟩ = .ja ∧
    teilungEingebracht f argKalender ⟨2026, 3, 4⟩ (some ⟨2026, 5, 5⟩) ⟨2026, 6, 1⟩ = .nein ∧
    teilungEingebracht f argKalender ⟨2026, 3, 4⟩ none ⟨2026, 5, 4⟩ = .offen ∧
    teilungEingebracht f argKalender ⟨2026, 3, 4⟩ none ⟨2026, 5, 5⟩ = .nein ∧
    teilungEingebracht f argKalender ⟨2017, 8, 31⟩ (some ⟨2017, 9, 4⟩) ⟨2017, 9, 4⟩ = .offen ∧
    teilungEingebracht f argKalender ⟨2017, 9, 1⟩ (some ⟨2017, 9, 4⟩) ⟨2017, 9, 4⟩ = .ja ∧
    teilungEingebracht f argKalender ⟨2020, 3, 4⟩ (some ⟨2020, 6, 4⟩) ⟨2020, 6, 4⟩ = .offen ∧
    inMonatsFrist f argKalender ⟨2020, 9, 1⟩ ⟨2021, 1, 4⟩ 3 = .nein ∧
    inMonatsFrist f argKalender ⟨2020, 8, 31⟩ ⟨2020, 12, 4⟩ 2 = .offen := by decide

/-- Priorität nach Gegenseitigkeit und nach Abkommen, Grenzen der Sechs- und Zweimonatsfrist. -/
example :
    let f : Fristfunktion := .handlung .keine
    let anm : Datum := ⟨2026, 3, 4⟩
    let a : Anspruch := ⟨.gegenseitigkeit true .ja, ⟨2025, 9, 4⟩, true, ⟨2026, 5, 4⟩, .ja, .ja⟩
    prioritaetstag f argKalender anm a = some ⟨2025, 9, 4⟩ ∧
    prioritaetstag f argKalender anm { a with frueher := ⟨2025, 9, 3⟩ } = some anm ∧
    prioritaetstag f argKalender anm { a with erklaertAm := ⟨2026, 5, 5⟩ } = some anm ∧
    prioritaetstag f argKalender anm { a with grundlage := .gegenseitigkeit false .ja } = some anm ∧
    prioritaetstag f argKalender anm { a with grundlage := .gegenseitigkeit true .nein } = some anm ∧
    prioritaetstag f argKalender anm { a with grundlage := .gegenseitigkeit true .offen } = none ∧
    prioritaetstag f argKalender anm { a with grundlage := .abkommen .ja, frueher := ⟨2026, 3, 4⟩ } = some anm ∧
    prioritaetstag f argKalender anm { a with grundlage := .abkommen .ja, frueher := ⟨2026, 3, 5⟩ } = none ∧
    prioritaetstag f argKalender anm { a with erklaertAm := ⟨2026, 3, 4⟩ } = some ⟨2025, 9, 4⟩ ∧
    prioritaetstag f argKalender anm { a with erklaertAm := ⟨2026, 3, 3⟩ } = none ∧
    prioritaetstag f argKalender anm { a with grundlage := .abkommen .ja, frueher := ⟨2024, 1, 1⟩ } = some ⟨2024, 1, 1⟩ ∧
    prioritaetstag f argKalender anm { a with grundlage := .abkommen .offen } = none ∧
    prioritaetstag f argKalender anm { a with mitTagUndLand := false } = some anm ∧
    prioritaetstag f argKalender anm { a with aktenzeichenBekannt := .nein } = some anm ∧
    prioritaetstag f argKalender anm { a with belegeVorgelegt := .nein } = some anm ∧
    prioritaetstag f argKalender anm { a with belegeVorgelegt := .offen } = none ∧
    prioritaetstag f argKalender ⟨2013, 12, 31⟩ a = none ∧
    berichtigungMoeglich f argKalender anm ⟨2026, 5, 4⟩ = .ja ∧ berichtigungMoeglich f argKalender anm ⟨2026, 5, 5⟩ = .nein ∧
    berichtigungMoeglich f argKalender ⟨2013, 12, 31⟩ ⟨2014, 1, 2⟩ = .offen ∧
    berichtigungMoeglich f argKalender fassung2014 ⟨2014, 1, 2⟩ = .ja := by decide

/-- Ausstellung: Priorität ab Einbringung, Dreimonatsfrist nach der Schließung; Vorrang und Zuerkennung. -/
example :
    let f : Fristfunktion := .handlung .keine
    let a : Ausstellung := ⟨true, true, ⟨2026, 1, 12⟩, ⟨2026, 1, 16⟩, true, true, ⟨2026, 4, 16⟩, .ja⟩
    ausstellungsPrioritaetstag f argKalender ⟨2026, 4, 16⟩ a = some ⟨2026, 1, 12⟩ ∧
    ausstellungsPrioritaetstag f argKalender ⟨2026, 4, 17⟩ { a with erklaertAm := ⟨2026, 4, 17⟩ } = some ⟨2026, 4, 17⟩ ∧
    ausstellungsPrioritaetstag f argKalender ⟨2026, 4, 16⟩ { a with markeAufWarenBenutzt := false } = some ⟨2026, 4, 16⟩ ∧
    ausstellungsPrioritaetstag f argKalender ⟨2026, 4, 16⟩ { a with nurAusgestellteWaren := false } = some ⟨2026, 4, 16⟩ ∧
    ausstellungsPrioritaetstag f argKalender ⟨2026, 4, 16⟩ { a with ausdruecklichBeansprucht := false } = some ⟨2026, 4, 16⟩ ∧
    ausstellungsPrioritaetstag f argKalender ⟨2026, 4, 16⟩ { a with erklaertAm := ⟨2026, 6, 17⟩ } = some ⟨2026, 4, 16⟩ ∧
    ausstellungsPrioritaetstag f argKalender ⟨2026, 4, 16⟩ { a with belegeVorgelegt := .offen } = none ∧
    ausstellungsPrioritaetstag f argKalender ⟨2013, 12, 31⟩ a = none ∧
    erstereHatVorrang .ja .ja .ja ⟨2026, 2, 2⟩ ⟨2026, 2, 3⟩ = .ja ∧ erstereHatVorrang .ja .ja .ja ⟨2026, 2, 3⟩ ⟨2026, 2, 2⟩ = .nein ∧
    erstereHatVorrang .ja .ja .ja ⟨2026, 2, 2⟩ ⟨2026, 2, 2⟩ = .offen ∧
    erstereHatVorrang .nein .ja .ja ⟨2026, 2, 2⟩ ⟨2026, 2, 3⟩ = .offen ∧
    erstereHatVorrang .ja .nein .ja ⟨2026, 2, 2⟩ ⟨2026, 2, 3⟩ = .offen ∧
    erstereHatVorrang .ja .ja .offen ⟨2026, 2, 2⟩ ⟨2026, 2, 3⟩ = .offen ∧
    zuerkennungGeboten .ja .nein = .ja ∧ zuerkennungGeboten .nein .ja = .ja ∧ zuerkennungGeboten .nein .nein = .offen ∧
    zuerkennungGeboten .offen .nein = .offen := by decide

/-- Erste Tage der Fassungen, die Grenzen der Zeit der Fristenunterbrechung 2020 und die Dreimonatsfrist der Ausstellung. -/
example :
    let f : Fristfunktion := .handlung .keine
    let am : Datum := ⟨2021, 6, 1⟩
    let a : Ausstellung := ⟨true, true, ⟨2026, 12, 1⟩, ⟨2027, 1, 4⟩, true, true, ⟨2027, 5, 14⟩, .ja⟩
    unionsmarkeGleichgehalten ⟨2019, 1, 14⟩ true .nein = .ja ∧ unionsmarkeGleichgehalten ⟨2019, 1, 13⟩ true .nein = .offen ∧
    rechercheUmfasst ⟨2023, 5, 31⟩ .eingetrageneMarke .ja = .offen ∧ rechercheUmfasst ⟨2023, 6, 1⟩ .eingetrageneMarke .ja = .ja ∧
    inMonatsFrist f argKalender ⟨2020, 1, 15⟩ am 2 = .nein ∧ inMonatsFrist f argKalender ⟨2020, 1, 16⟩ am 2 = .offen ∧
    inMonatsFrist f argKalender ⟨2019, 2, 16⟩ am 2 = .nein ∧ inMonatsFrist f argKalender ⟨2020, 8, 31⟩ am 2 = .offen ∧
    inMonatsFrist f argKalender ⟨2020, 9, 1⟩ am 2 = .nein ∧
    ausstellungsPrioritaetstag f argKalender ⟨2027, 3, 31⟩ a = some ⟨2026, 12, 1⟩ ∧
    ausstellungsPrioritaetstag f argKalender ⟨2014, 1, 1⟩
      { a with beguenstigungZuerkannt := false, einbringung := ⟨2013, 12, 1⟩, schliessung := ⟨2013, 12, 20⟩ } = some ⟨2014, 1, 1⟩ ∧
    ausstellungsPrioritaetstag f argKalender ⟨2027, 1, 4⟩ { a with erklaertAm := ⟨2027, 1, 4⟩ } = none ∧
    ausstellungsPrioritaetstag f argKalender ⟨2027, 1, 5⟩ { a with erklaertAm := ⟨2027, 1, 5⟩ } = some ⟨2026, 12, 1⟩ ∧
    ausstellungsPrioritaetstag f argKalender ⟨2027, 1, 4⟩ { a with beguenstigungZuerkannt := false } = some ⟨2027, 1, 4⟩ ∧
    ausstellungsPrioritaetstag f argKalender ⟨2027, 3, 31⟩ { a with einbringung := ⟨2027, 1, 5⟩ } = none ∧
    ausstellungsPrioritaetstag f argKalender ⟨2027, 3, 31⟩ { a with einbringung := ⟨2027, 1, 4⟩ } = some ⟨2027, 1, 4⟩ ∧
    ausstellungsPrioritaetstag f argKalender ⟨2027, 3, 31⟩ { a with einbringung := ⟨2027, 4, 1⟩ } = none ∧
    ausstellungsPrioritaetstag f argKalender ⟨2026, 11, 30⟩ a = none ∧
    ausstellungsPrioritaetstag f argKalender ⟨2027, 3, 31⟩ { a with erklaertAm := ⟨2027, 3, 30⟩ } = none ∧
    ausstellungsPrioritaetstag f argKalender ⟨2013, 12, 31⟩ a = none := by decide

end AustrianLawLean.MarkSchG.Anmeldung
