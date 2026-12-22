import AustrianLawLean.Grundlagen.Wertung

/-!
# Bücherlicher Vormann und außerbücherliche Kette (GBG §§ 21, 22, 23)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, Allgemeines Grundbuchsgesetz 1955 (GBG 1955, BGBl. Nr. 39/1955, Gesetzesnummer `10001941`): § 21 (`NOR12025537`), § 22 (`NOR12025538`), § 23 (`NOR40173190`).

Zitate:
* **§ 21 GBG:** „Eintragungen sind nur wider den zulässig, der zur Zeit des Ansuchens als Eigentümer der Liegenschaft oder des Rechtes, in Ansehung deren die Eintragung erfolgen soll, im Grundbuch erscheint oder doch gleichzeitig als solcher einverleibt oder vorgemerkt wird.“
* **§ 22 Satz 1 GBG:** „Ist eine Liegenschaft oder ein bücherliches Recht auf mehrere Personen nacheinander außerbücherlich übertragen worden, so kann der letzte Übernehmer unter Nachweisung seiner Vormänner verlangen, daß die bücherliche Übertragung unmittelbar auf seine Person vorgenommen werde.“
* **§ 22 Satz 2 GBG:** „Ist eine Hypothekarforderung, die außerbücherlich auf einen Dritten übergegangen ist, getilgt worden, so kann der Schuldner die Löschung des Pfandrechtes ohne vorhergehende Eintragung der außerbücherlichen Übertragung begehren.“
* **§ 23 GBG:** „Wird ein zu einer Verlassenschaft gehöriges unbewegliches Gut oder bücherliches Recht veräußert, so ist dem Erwerber die Eintragung seines Rechtes unmittelbar nach dem Verstorbenen zu bewilligen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Übergangsrecht (§ 137 Abs 6 Z 2 GBG, am RIS gelesen):** § 23 in der Fassung des ErbRÄG 2015 trat am 1. Jänner 2017
in Kraft; geändert wurde nur der Wortlaut (vorher ‚Erblasser‘, jetzt ‚Verstorbenen‘). Kein Ergebnis hängt davon ab.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz, Abfrage „GBG § n“, höchstens zehn Treffer je Paragraph; mehr Treffer wurden nicht gelesen). Die Rechtssätze sind zum Teil zu früheren Fassungen ergangen.

* **RS0115386** (`ECLI:AT:OGH0002:2001:RS0115386`): Lesart zu § 21 (`eintragungGegenVormann`): Ausnahme in besonderen Fällen (Eingabe `gesetzlicheAusnahme`).
* **RS0011313** (`ECLI:AT:OGH0002:1976:RS0011313`): Lesart zu § 21 (`eintragungGegenVormann`): Maßgeblich ist der Grundbuchsstand. »Die Bestimmungen der §§ 21 und 94 GrundbuchsGesetz verhindern im Grundbuchsverkehr jede Bedachtnahme auf die tatsächlichen Eigentumsverhältnisse, solange sie nicht im Grundbuch ihren Niederschlag gefunden haben. Eine bücherliche Eintragung gegen die Erben ist daher unzulässig, auch wenn sie bereits nach materiellem Recht Liegenschaftseigentümer sind (ebenso ZBl 1935/274).«
* **RS0060662** (`ECLI:AT:OGH0002:1994:RS0060662`): Zu § 22 Satz 1 (`nachweisKette`), Lesart: nachgewiesen ist eine Übertragung nur in verbücherungsfähiger Art (in der Wertung `nachgewiesen`). »Jeder Zwischenerwerber muss das einzutragende Recht in verbücherungsfähiger Art und Weise erworben haben. Für die außerbücherliche Übertragung eines bücherlichen Rechtes im Sinne der § 22 GBG reicht nämlich die Verschaffung einer bloß obligatorischen Rechtsposition nicht aus. Den Tabularbesitz des bücherlichen Vormannes vermag nur der zu übertragen, der selbst über eine entsprechende Anwartschaft verfügt, also ohne weiteres Zutun seines Vormannes die Eintragung des erworbenen Rechtes ins Grundbuch erwirken könnte. Geschlossen im Sinne des § 22 GBG ist daher die Kette von Übertragungsakten zwischen bücherlichem Vormann und Eintragungswerber nur dann, wenn jeder der "Vormänner" des Einzutragenden über alle Eintragungsunterlagen verfügt, die das Gesetz für die Einverleibung fordert.«
* **RS0044159** (`ECLI:AT:OGH0002:1995:RS0044159`): nicht modelliert: Verbücherungsklausel in der Einantwortungsurkunde.
* **RS0108657** (`ECLI:AT:OGH0002:1997:RS0108657`): nicht modelliert: Eintragung im angemerkten Rang (§ 56 Abs 2, Paket 2).
* **RS0060673** (`ECLI:AT:OGH0002:1991:RS0060673`): nicht modelliert: Bezeichnung von Einzelkaufleuten.
* **RS0131043** (`ECLI:AT:OGH0002:2016:RS0131043`): nicht modelliert: Abschreibung durch den noch nicht eingetragenen Erben.
* **RS0130566** (`ECLI:AT:OGH0002:2015:RS0130566`): nicht modelliert: Nachweis außerbücherlichen Miteigentums.
* **RS0060699** (`ECLI:AT:OGH0002:1994:RS0060699`): nicht modelliert: Abweichung von § 21 durch Anerkenntnis.
* **RS0117693** (`ECLI:AT:OGH0002:2003:RS0117693`): nicht modelliert: Eigentumserwerb des Erstehers.
* **RS0060710** (`ECLI:AT:OGH0002:1990:RS0060710`): Lesart zu § 22 Satz 1 (`nachweisKette`): geschlossene Kette. »§ 22 GBG ist nur scheinbar eine Ausnahme gegenüber der Bestimmung des § 21 GBG. In Wahrheit ist nämlich eine geschlossene Kette von Urkunden erforderlich, aus welchen zu ersehen ist, dass der bücherliche Vormann (§ 21 GBG) seine Rechte an die Vormänner übertragen hat, von denen nunmehr der neue Erwerber seine Rechte ableitet. Diese Bestimmung weist somit nur darauf hin, dass es nicht notwendig ist, zuerst die Zwischenübertragungen bücherlich durchzuführen. Der letzte Übernehmer kann daher seine Rechte im Grundbuch eintragen lassen, wenngleich sein unmittelbarer Vormann im Grundbuch nicht aufscheint; dies aber immer nur dann, wenn der Rechtserwerb bis zum unmittelbaren bücherlichen Vormann durch eintragungsfähige Urkunden nachgewiesen ist.«
* **RS0107463** (`ECLI:AT:OGH0002:1997:RS0107463`): nicht modelliert: Einordnung der außerbücherlichen Übertragung in Titel und Modus.
* **RS0009807** (`ECLI:AT:OGH0002:1959:RS0009807`): nicht modelliert: Ersitzung an öffentlichem Gut.
* **RS0007872** (`ECLI:AT:OGH0002:1949:RS0007872`): nicht modelliert: Übergabsvertrag und Verlassenschaft.
* **RS0012209** (`ECLI:AT:OGH0002:1948:RS0012209`): nicht modelliert: Gütergemeinschaft und Erbanfall.
* **RS0107464** (`ECLI:AT:OGH0002:1997:RS0107464`): nicht modelliert: Weiterveräußerung durch den vorgemerkten Eigentümer (§ 22).
* **RS0011290** (`ECLI:AT:OGH0002:1953:RS0011290`): nicht modelliert: Bedeutung der außerbücherlichen Übertragung.
* **RS0060716** (`ECLI:AT:OGH0002:1990:RS0060716`): Zu § 23, nur zitiert: »Es wäre eine sachlich nicht zu rechtfertigende Ungleichbehandlung, könnte der Eigentümer, dessen Eigentumsrecht einverleibt ist, und nach seinem Ableben seine Verlassenschaft die Anmerkung der Rangordnung für die beabsichtigte Veräußerung mit dem Wirkungen der §§ 53 ff GBG erlangen, nicht aber sein Erbe, der durch die wirksame Einantwortung schon vor Verbücherung Eigentum erlangte, die Liegenschaft aber unter Inanspruchnahme des § 23 GBG ohne seine Eintragung einem Erwerber veräußern will.«
* **RS0060724** (`ECLI:AT:OGH0002:1990:RS0060724`): nicht modelliert: Einschreiten des eingeantworteten Erben (§ 53, Paket 2).
* **RS0008366** (`ECLI:AT:OGH0002:1952:RS0008366`): nicht modelliert: Mitwirkung beim Vermächtnis (§ 23, AußStrG).
* **RS0122604** (`ECLI:AT:OGH0002:2007:RS0122604`): nicht modelliert: Rechtsfürsorge des Grundbuchsgerichts.
* **RS0008177** (`ECLI:AT:OGH0002:1983:RS0008177`): nicht modelliert: Verfügung des Erben vor der Einantwortung.

**VwGH und VfGH** (Rechtssätze, „GBG § n“, abgefragt am 22. Dezember 2026):

* VwGH (`ECLI:AT:VWGH:1986:1986070217.X03`): Zu § 22 Satz 1, nur zitiert: Ein Tausch, der nicht zwischen den Eigentümern geschlossen wurde, ist nicht verbücherungsfähig.
* VwGH (`ECLI:AT:VWGH:2015:RO2015160023.J01`): nicht modelliert: Kette von Erwerbsvorgängen mit Zuschlag (§ 22), Gebührenrecht.
* VwGH (`ECLI:AT:VWGH:1986:1986160020.X01`): Zu § 22 Satz 1, nur zitiert: Vereinfachung grundbuchstechnischer Art.
* VwGH (`ECLI:AT:VWGH:2018:RO2018160019.J03`): Zu § 23 idF vor dem ErbRÄG 2015, nur zitiert.
* Nicht modelliert (Gebühren-, Agrar-, Bau-, Wasser-, Straßen-, Verfahrensrecht oder ohne Aussage zu den gerechneten Fragen): VfGH `ECLI:AT:VFGH:1988:V12.1987`, VwGH `ECLI:AT:VWGH:1995:1994070026.X06`, VwGH `ECLI:AT:VWGH:1995:1994070026.X07`, VwGH `ECLI:AT:VWGH:1995:1994070026.X08`, VwGH `ECLI:AT:VWGH:2003:2002160111.X02`, VwGH `ECLI:AT:VWGH:1989:1988160200.X01`.

## Spannungen

Keine dokumentierte Abweichung zwischen Wortlaut und Rechtsprechung.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 23 sagt nicht, was für den Erben gilt, der selbst eingetragen werden will.

## Befunde

* **Kette ohne Lücke (`kette_mit_luecke`):** Jede Übertragung muss von dem ausgehen, der vorher übernommen hat.
* **Kette auch im Exekutionsrecht:** `EO.Buechereintragung350.vormaenner350` ist aus `nachweisKette` definiert.
* **Vormann oder gleichzeitig (`eintragung_nur_gegen_vormann`).**

## Annahmen

* Personen sind durch Nummern bezeichnet. Die Verbücherungsfähigkeit jeder Übertragung (RS0060662) steckt in der
  Wertung `nachgewiesen`.

## Mutationstest

Nach den Review-Befunden mit `tools/mutiere.py -j 1`, nur die geänderten Definitionen (`eintragungGegenVormann`): 4 Mutanten, alle gültig und getötet.

## Nicht modelliert

Welche Gesetze § 21 durchbrechen (Eingabe), die Einantwortung, die Abschreibung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 21, 22, 23 GBG, OGH RS0011313, RS0060710 | `eintragung_nur_gegen_vormann`, `kette_mit_luecke`, `loeschung_ohne_zwischeneintragung`

namespace AustrianLawLean.GBG.Vormann

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 21: Ist eine Eintragung gegen diese Person zulässig? Ja, wenn sie zur Zeit des Ansuchens als Eigentümer (der
    Liegenschaft oder des Rechtes) im Grundbuch erscheint oder gleichzeitig einverleibt oder vorgemerkt wird (OGH RS0011313);
    sonst nur, wenn eine gesetzliche Durchbrechung greift (Wertung, etwa § 13c Abs 3 WEG nach OGH RS0115386).
    @key 10001941/p21/t1 -/
def eintragungGegenVormann (imGrundbuchAlsEigentuemer gleichzeitigEingetragen : Bool) (gesetzlicheAusnahme : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool (imGrundbuchAlsEigentuemer || gleichzeitigEingetragen)) gesetzlicheAusnahme

/-- Eine außerbücherliche Übertragung. -/
structure Uebertragung where
  /-- Wer übertragen hat. -/
  von : Nat
  /-- Wer übernommen hat. -/
  an : Nat
  /-- Ist die Übertragung nachgewiesen (Wertung)? -/
  nachgewiesen : Wertung
  deriving DecidableEq, Repr

/-- § 22 Satz 1: Kann der letzte Übernehmer die Übertragung unmittelbar auf sich verlangen? Die Kette beginnt beim Eingetragenen, jede Übertragung geht vom vorigen Übernehmer aus und ist nachgewiesen (OGH RS0060710). Ohne Übertragung muss der Eingetragene selbst der letzte Übernehmer sein.
    @key 10001941/p22/t1/satz1 -/
def nachweisKette (eingetragen : Nat) : List Uebertragung → Nat → Wertung
  | [], letzter => Wertung.ofBool (eingetragen = letzter)
  | u :: us, letzter => Wertung.und (Wertung.und (Wertung.ofBool (u.von = eingetragen)) u.nachgewiesen) (nachweisKette u.an us letzter)

/-- § 22 Satz 2: Kann der Schuldner die Löschung ohne Eintragung der außerbücherlichen Übertragung begehren? Ist die außerbücherlich übergegangene Hypothekarforderung getilgt: ja; sonst sagt Satz 2 nichts.
    @key 10001941/p22/t1/satz2 -/
def loeschungOhneUebertragung (ausserbuecherlichUebergegangen getilgt : Bool) : Wertung :=
  if ausserbuecherlichUebergegangen && getilgt then .ja else .offen

/-- § 23: Wird dem Erwerber die Eintragung unmittelbar nach dem Verstorbenen bewilligt? Bei Veräußerung eines zur Verlassenschaft gehörigen unbeweglichen Gutes oder bücherlichen Rechtes ja; sonst sagt § 23 nichts.
    @key 10001941/p23/t1 -/
def eintragungNachVerstorbenem (gehoertZurVerlassenschaft wirdVeraeussert : Bool) : Wertung :=
  if gehoertZurVerlassenschaft && wirdVeraeussert then .ja else .offen

/-- § 21: Ohne Buchstand nur mit gesetzlicher Ausnahme. -/
theorem eintragung_nur_gegen_vormann :
    eintragungGegenVormann false false .nein = .nein ∧ eintragungGegenVormann true false .nein = .ja ∧
      eintragungGegenVormann false true .nein = .ja ∧ eintragungGegenVormann false false .ja = .ja ∧
      eintragungGegenVormann false false .offen = .offen := by decide

/-- § 22 Satz 1: Eine geschlossene Kette genügt, eine Lücke oder ein fehlender Nachweis nicht. -/
theorem kette_mit_luecke :
    nachweisKette 1 [⟨1, 2, .ja⟩, ⟨2, 3, .ja⟩] 3 = .ja ∧ nachweisKette 1 [⟨1, 2, .ja⟩, ⟨4, 3, .ja⟩] 3 = .nein ∧
      nachweisKette 1 [⟨1, 2, .offen⟩] 2 = .offen ∧ nachweisKette 1 [⟨1, 2, .ja⟩] 3 = .nein ∧ nachweisKette 5 [] 5 = .ja := by
  decide

/-- § 22 Satz 2: Nur bei Tilgung. -/
theorem loeschung_ohne_zwischeneintragung :
    loeschungOhneUebertragung true true = .ja ∧ loeschungOhneUebertragung true false = .offen ∧
      loeschungOhneUebertragung false true = .offen := by decide

/-- § 23: Nur beim veräußerten Verlassenschaftsgut. -/
theorem unmittelbar_nach_verstorbenem :
    eintragungNachVerstorbenem true true = .ja ∧ eintragungNachVerstorbenem true false = .offen ∧
      eintragungNachVerstorbenem false true = .offen := by decide

end AustrianLawLean.GBG.Vormann
