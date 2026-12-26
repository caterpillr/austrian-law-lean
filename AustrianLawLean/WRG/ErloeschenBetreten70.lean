import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.WRG.Zwangsrechte60
import AustrianLawLean.WRG.Eingriffe56

/-!
# Nach dem Erlöschen, Notnutzung und Betretungsrecht (§§ 70 bis 72 WRG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, WRG (Gesetzesnummer `10010290`): § 70 (`NOR12141196`), § 71 (`NOR12141197`), § 72 (`NOR40044144`).

Zitate:
* **§ 70 WRG:**
  * § 70 Abs 1 Satz 1: „Mit dem Erlöschen einer wasserrechtlichen Bewilligung erlöschen alle nach den §§ 63 bis 67 eingeräumten oder aus Anlaß des wasserrechtlichen Verfahrens durch Übereinkommen bestellten, nicht im Grundbuch eingetragenen Dienstbarkeiten, soweit sie durch das Erlöschen des Wasserrechtes entbehrlich geworden sind.“
  * § 70 Abs 1 Satz 2: „Ist jedoch eine solche Dienstbarkeit im Grundbuch eingetragen, so kann sowohl der Eigentümer des belasteten Gutes als auch der bisherige Wasserberechtigte die ausdrückliche Aufhebung der Dienstbarkeit bei der Wasserrechtsbehörde verlangen.“
  * § 70 Abs 2 Satz 1: „Hat zufolge Enteignungsbescheides oder gütlicher, anläßlich des wasserrechtlichen Verfahrens getroffener Vereinbarung die Übertragung eines Grundstückes für Zwecke einer Wasseranlage stattgefunden, so kann der frühere Eigentümer oder sein Erbe binnen einem Jahre nach behördlicher Verständigung vom Erlöschen des Wasserrechtes bei der Wasserrechtsbehörde den Antrag stellen, zu seinen Gunsten die Rückübereignung gegen angemessene Entschädigung (§ 117) auszusprechen.“
  * § 70 Abs 2 Satz 2: „Bei Grundflächen, die vor ihrer Enteignung zu einem eine wirtschaftliche Einheit bildenden Gute gehört haben, steht dieser Anspruch dem Eigentümer des Gutes zu.“
* **§ 71 WRG:**
  * § 71 Abs 1 Satz 1: „Bei Feuersgefahr oder beim Eintritt vorübergehenden, dringende Abhilfe erfordernden Wassermangels ist die Bezirksverwaltungsbehörde oder, wenn deren Weisung wegen Gefahr im Verzuge nicht abgewartet werden kann, der Bürgermeister, dessen Stellvertreter oder der vom Bürgermeister ermächtigte Feuerwehrkommandant befugt, wegen zeitweiser Benutzung von öffentlichen Gewässern sowie von Privatgewässern die durch das öffentliche Interesse gebotenen Verfügungen zu treffen und nötigenfalls unverzüglich vollstrecken zu lassen.“
  * § 71 Abs 1 Satz 2: „Ausgenommen sind geschlossene Wasserleitungen fremder Gemeinden und Betriebswasserleitungen öffentlicher Eisenbahnen.“
  * § 71 Abs 2 Satz 1: „Erwächst hiedurch ein erheblicher Schaden, so können die Eigentümer des Wassers und andere Wasserbenutzungsberechtigte eine Entschädigung von der Ortschaft oder Gemeinde beanspruchen, zu deren Gunsten die vorübergehende Wassernutzung verfügt worden ist.“
  * § 71 Abs 2 Satz 2: „Der Anspruch erlischt, wenn er nicht binnen drei Monaten nach Eintreten des Schadens bei der Bezirksverwaltungsbehörde geltend gemacht wird.“
* **§ 72 WRG:**
  * § 72 Abs 1 Satz 1: „Die Eigentümer von Grundstücken und die Wasserberechtigten haben“
  * § 72 Abs 1 lit a: „zu Instandhaltungsarbeiten an Gewässern,“
  * § 72 Abs 1 lit b: „zur Ausführung und Instandhaltung von Wasserbauten und Anlagen,“
  * § 72 Abs 1 lit c: „zur Durchführung letztmaliger Vorkehrungen,“
  * § 72 Abs 1 lit d: „zur Ermittlung einer Gewässergefährdung,“
  * § 72 Abs 1 lit e: „zur Durchführung von Maßnahmen zur Vermeidung und Bekämpfung einer Gewässerverunreinigung,“
  * § 72 Abs 1 lit f: „zur Herstellung des gesetzmäßigen Zustandes,“
  * § 72 Abs 1 lit g: „zur Errichtung, Erhaltung und für den Bestand von staatlichen gewässerkundlichen Einrichtungen sowie zur Vornahme von Beobachtungen und Messungen sowie“
  * § 72 Abs 1 lit h: „zur Durchführung der Gewässeraufsicht“
  * § 72 Abs 1 Schlussteil Satz 1: „das Betreten und Benutzen ihrer Grundstücke insbesondere zur Zu- und Abfuhr und zur Ablagerung von Baustoffen, Geräten, Werkzeugen und dgl., zur Zubereitung der Baustoffe, zur Vornahme von Erhebungen und Untersuchungen sowie zur Entnahme von Proben, einschließlich der Entnahme von Fischen, sonstigen Wassertieren und Pflanzen zu Zwecken der Überwachung und zur Einrichtung von Untersuchungs- und Überwachungseinrichtungen insoweit zu dulden, als sich dies als unbedingt notwendig erweist; die Wasserberechtigten sind in gleicher Weise gehalten, eine vorübergehende Einschränkung oder Einstellung der Wasserbenutzung zu dulden.“
  * § 72 Abs 1 Schlussteil Satz 2: „Desgleichen sind die Fischereiberechtigen in gleicher Weise gehalten, die oben genannten Entnahmen zu Zwecken der Überwachung zu dulden.“
  * § 72 Abs 1 Schlussteil Satz 3: „Die ihnen hiedurch verursachten vermögensrechtlichen Nachteile sind zu ersetzen (§ 117), soweit nicht ein Anspruch auf unentgeltliche Gestattung besteht.“
  * § 72 Abs 1 Schlussteil Satz 4: „Die Vorschriften über das Betreten von Eisenbahngrundstücken werden nicht berührt.“
  * § 72 Abs 2: „Die Ersatzansprüche (Abs. 1) sind bei sonstigem Verluste binnen drei Monaten nach dem Tag, an dem der Betroffene von dem Schaden Kenntnis erlangt hat, bei der Wasserrechtsbehörde geltend zu machen (§ 117).“
  * § 72 Abs 3: „Auf Antrag der Beteiligten ist dem Unternehmer der Anlage zur Beendigung der Arbeit und Fortschaffung des Materials von der Wasserrechtsbehörde eine angemessene Frist zu bestimmen.“
  * § 72 Abs 4 Satz 1: „Bei behördlich angeordneten Maßnahmen (§§ 31, 138 Abs. 1 und 3) nach Abs. 1 lit. e und f, deren Durchsetzung im Vergleich zu den Nachteilen betroffener Dritter überwiegende Vorteile im öffentlichen Interesse erwarten läßt, sind auch substantielle und dauernde Eingriffe in fremde Rechte zulässig.“
  * § 72 Abs 4 Satz 2: „Die Abs. 1 und 2 finden sinngemäß Anwendung.“
  * § 72 Abs 4 Satz 3: „Die nach Abs. 1 zu Verpflichtenden sind vor der Anordnung von Maßnahmen nach §§ 31 oder 138 – dringende Fälle ausgenommen – zu hören.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026.

* **§ 70 Abs 1, VwGH Ro 2014/07/0020** (24. 11. 2016, `ECLI:AT:VWGH:2016:RO2014070020.J01`): »Entscheidend für die Einräumung der von der Partei angestrebten Dienstbarkeit eines Geh- und Fahrtrechtes ist, ob aus Anlass der dieser Partei vormals erteilten wasserrechtlichen Bewilligung ein solches Geh- und Fahrtrecht erforderlich gewesen und ob dieses unentbehrlich geworden ist (vgl. § 70 Abs. 1 WRG 1959).« Zur Anwendung des § 70 Abs 1 im Verfahren; nicht als eigene Regel modelliert.
* **§ 72 Abs 1 lit b, VwGH Ro 2017/07/0007** (27. 4. 2017, `ECLI:AT:VWGH:2017:RO2017070007.J02`): »Für die vorübergehende Inanspruchnahme von fremden Grundstücken zur Ausführung und Erhaltung von Wasserbauten sieht § 72 Abs. 1 lit. b WRG 1959 eine Legalservitut vor, die eine Benutzung benachbarter Grundstücke ohne Zustimmung des betroffenen Grundeigentümers und ohne wasserrechtliches Verfahren ermöglicht (vgl. E 17. Dezember 2009, 2007/07/0008).« Die Duldung folgt aus dem Gesetz (`duldung72`).
* **§ 72, VwGH Ro 2017/07/0007** (27. 4. 2017, `ECLI:AT:VWGH:2017:RO2017070007.J04`): »Die Einräumung eines Zwangsrechtes scheidet für die in § 72 WRG 1959 genannten gesetzlichen Verpflichtungen aus (vgl. E 9. März 2000, 99/07/0094).«
* **§ 72 Abs 1, VwGH Ra 2021/07/0106** (23. 8. 2023, `ECLI:AT:VWGH:2023:RA2021070106.L02`): »Die Duldungspflicht nach § 72 WRG 1959 besteht nur, wenn die Erreichung des (gesetzlich vorgesehenen) Zweckes nicht anders möglich ist.« Zur Wertung `unbedingtNotwendig`.
* **§ 72 Abs 1, VwGH Ra 2021/07/0106** (23. 8. 2023, `ECLI:AT:VWGH:2023:RA2021070106.L01`): »§ 72 WRG 1959 sieht keine Interessenabwägung vor. § 72 Abs. 1 WRG 1959 enthält allerdings eine gesetzliche Einschränkung auf das unbedingt Notwendige (E 25. Juni 2009, 2006/07/0110).«
* **§ 72 Abs 1, VwGH Ra 2022/07/0060** (6. 6. 2024, `ECLI:AT:VWGH:2024:RA2022070060.L03`): Die Duldungspflicht kann durch Bescheid konkretisiert werden; dabei können betroffene Dritte alle Einwendungen erheben. Nicht modelliert (Verfahren).
* **§ 72 Abs 1, OGH RS0109023** (`ECLI:AT:OGH0002:1997:RS0109023`): »Maßnahmen nach § 72 Abs 1 WRG dürfen nur vorübergehend und nicht mit einem Eingriff in die Substanz der belasteten Nutzung verbunden sein« Der Rechtssatz von 1997 nennt Abs 4 nicht; das Modell lässt dauernde und Substanzeingriffe nur dort zu (`duldung72`).
* **§ 72 Abs 1, OGH RS0129071** (`ECLI:AT:OGH0002:2013:RS0129071`): »Das durch § 72 Abs 1 WRG eingeräumte Recht zum Betreten und Benützen fremder Grundstücke ist eine Eigentumsbeschränkung (Legalservitut), die im ordentlichen Rechtsweg durchgesetzt werden kann.«
* **§ 72 Abs 1, OGH RS0109022** (`ECLI:AT:OGH0002:1997:RS0109022`): »Durch § 72 Abs 1 WRG sind auch Personen begünstigt, die nicht Träger einer wasserrechtlichen Bewilligung, wohl aber Adressaten eines gesetzlichen oder wasserrechtsbehördlichen Auftrags sind.«

## Spannungen

### Wie wird die Duldung nach § 72 durchgesetzt?

**Art:** Gerichte

**Wortlaut:** § 72 Abs 1 verpflichtet Grundeigentümer und Wasserberechtigte unmittelbar („haben … zu dulden“); ein Bescheid ist nicht genannt, und § 60 Abs 3 nennt nur die lit a bis c.

**Rechtsprechung:** OGH RS0129071: die Legalservitut kann »im ordentlichen Rechtsweg durchgesetzt werden«. OGH RS0045860: »Die Legalservitut nach § 72 Abs 1 WRG ist bei verfassungskonformer Interpretation vor den ordentlichen Gerichten durchzusetzen.« LG RKL0000109 (`ECLI:AT:LG00729:2011:RKL0000109`) sagt zuerst, die Benutzung sei »ohne Zustimmung des betroffenen Eigentümers und ohne wasserrechtliches Verfahren« zu dulden, dann: »Diese Verpflichtung kann aber rechtens erst aufgrund eines die Duldungsverpflichtung konkret aussprechenden Bescheides umgesetzt werden.« Ob es zur Durchsetzung also erst einen Bescheid braucht, ist strittig.

**Modell:** `WRG.ErloeschenBetreten70.duldung72` rechnet die Duldungspflicht ohne Bescheid; die Durchsetzung rechnet es nicht.

## Befunde

* **Befund in Alltagssprache (`wrg_duldung_nur_unbedingt_notwendig`):** Ihr Grundstück darf für bestimmte Wasserarbeiten betreten werden, aber nur, soweit das unbedingt notwendig ist. Für eine dauernde Nutzung gibt es andere Wege (Zwangsrecht, § 111 Abs 4).
* **Befund in Alltagssprache (`wrg_dienstbarkeit_wie_29`):** Eine nicht im Grundbuch stehende Dienstbarkeit erlischt mit dem Wasserrecht von selbst, soweit sie nicht mehr gebraucht wird.
* **Notnutzung (`wrg_notnutzung_befugnis`):** Bei Feuersgefahr oder dringendem Wassermangel darf auch ein ermächtigter Feuerwehrkommandant verfügen, wenn man nicht auf die Bezirksverwaltungsbehörde warten kann.

## Annahmen

* Ob die Fristen der §§ 70 bis 72 materielle oder verfahrensrechtliche sind, hat keine der gelesenen Entscheidungen geklärt. Gerechnet wird mit `WRG.Zwangsrechte60.fristgerecht`.
* Für Fristen, die vor 2000 beginnen, ist das Ergebnis `offen`; § 72 Abs 2 war in der Fassung vom 1. Juni 2000 wortgleich. Die Ersatzfrist rechnet `Eingriffe56.ersatzFrist58` (dieselbe wie über § 58 Abs 3).
* `.gewaesserkundlicheEinrichtungen` (lit g) nennt ausdrücklich den „Bestand“, der auf Dauer angelegt ist, während RS0109023 nur vorübergehende Eingriffe zulässt. Für einen dauernden Eingriff ist die Antwort `offen`.
* Andere als die in Abs 1 Genannten (`.sonstige`, etwa Mieter) und, unter Abs 4, andere „fremde Rechte“ nennt das Gesetz nicht oder nur allgemein: `offen`, nicht `nein`.
* Die Wertungen „unbedingt notwendig“, „erheblich“ und „entbehrlich“ kommen als Eingabe.

## Nicht modelliert

* @nicht-modelliert p72/abs1/satz1: Einleitung der Aufzählung der Verpflichteten
* @nicht-modelliert p72/abs1/s1/satz4: Verweis, der die Vorschriften über das Betreten von Eisenbahngrundstücken unberührt lässt
* @nicht-modelliert p72/abs3: Pflicht der Behörde, auf Antrag eine angemessene Frist zu bestimmen; keine Rechnung
* Höhe der Entschädigungen und der Ersätze (§ 117), Verfahren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 70 bis 72 WRG: Erlöschen von Dienstbarkeiten und Rückübereignung, Notverfügungen bei Feuer und Wassermangel, Betretungsrecht (unbedingt notwendig) | `wrg_duldung_nur_unbedingt_notwendig`, `wrg_dienstbarkeit_wie_29`, `wrg_notnutzung_befugnis`

namespace AustrianLawLean.WRG.ErloeschenBetreten70

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WRG.Zwangsrechte60

/-! ## § 70: Dienstbarkeiten und Rückübereignung -/

/-- Wie die Dienstbarkeit entstanden ist. -/
inductive Herkunft where
  /-- Nach den §§ 63 bis 67 eingeräumt. -/
  | nach63bis67
  /-- Durch Übereinkommen aus Anlass des wasserrechtlichen Verfahrens bestellt. -/
  | uebereinkommenImVerfahren
  /-- Anders entstanden, etwa durch Vertrag ohne Verfahren. -/
  | andere
  deriving DecidableEq, Repr

/-- § 70 Abs 1 Satz 1: Erlischt die Dienstbarkeit mit der Bewilligung von selbst? `entbehrlich`: durch das Erlöschen des Wasserrechts entbehrlich geworden.
    @key p70/abs1/satz1 -/
def dienstbarkeitErlischtVonSelbst (h : Herkunft) (imGrundbuch : Bool) (entbehrlich : Wertung) : Wertung :=
  match h with
  | .andere => .nein
  | _ => (Wertung.ofBool (!imGrundbuch)).und entbehrlich

/-- Wer die Aufhebung verlangen kann. -/
inductive Verlangender where
  | eigentuemerDesBelastetenGutes
  | bisherigerWasserberechtigter
  | andereOrganisation
  deriving DecidableEq, Repr

/-- § 70 Abs 1 Satz 2: Kann die ausdrückliche Aufhebung einer eingetragenen, entbehrlich gewordenen Dienstbarkeit dieser Art verlangt werden?
    @key p70/abs1/satz2 -/
def aufhebungVerlangbar (h : Herkunft) (imGrundbuch : Bool) (entbehrlich : Wertung) (wer : Verlangender) : Wertung :=
  match h, wer with
  | .andere, _ => .nein
  | _, .andereOrganisation => .nein
  | _, _ => (Wertung.ofBool imGrundbuch).und entbehrlich

/-- Wer die Rückübereignung beantragt. -/
inductive Antragsteller where
  | fruehererEigentuemer
  | erbe
  | eigentuemerDesGutes
  | dritter
  deriving DecidableEq, Repr

/-- § 70 Abs 2 Satz 1 und 2: Steht der Anspruch dieser Person zu? `gehoerteZuWirtschaftlicherEinheit`: die Fläche gehörte vor der Enteignung zu einem eine wirtschaftliche Einheit bildenden Gut.
    @key p70/abs2/satz2 -/
def anspruchsberechtigtRueckuebereignung (wer : Antragsteller) (gehoerteZuWirtschaftlicherEinheit : Bool) : Bool :=
  if gehoerteZuWirtschaftlicherEinheit then wer = .eigentuemerDesGutes
  else wer = .fruehererEigentuemer || wer = .erbe

/-- § 70 Abs 2: Ist der Antrag auf Rückübereignung berechtigt und rechtzeitig? `uebertragenImVerfahren`: durch Enteignungsbescheid oder gütliche Vereinbarung anlässlich des Verfahrens für eine
    Wasseranlage; `verstaendigung`: Tag der behördlichen Verständigung vom Erlöschen. Ohne sie läuft die Frist nicht an; ob der Antrag dann schon zulässig ist, sagt das Gesetz nicht.
    @key p70/abs2/satz1 -/
def rueckuebereignung (uebertragenImVerfahren wasserrechtErloschen : Bool) (wer : Antragsteller) (gehoerteZuWirtschaftlicherEinheit : Bool) (verstaendigung : Option Datum) (eingelangt : Datum)
    (zurPost : Option Datum) : Wertung :=
  if uebertragenImVerfahren && wasserrechtErloschen && anspruchsberechtigtRueckuebereignung wer gehoerteZuWirtschaftlicherEinheit then
    match verstaendigung with
    | none => .offen
    | some v => fristgerecht v (Datum.plusMonate v 12) eingelangt zurPost
  else .nein

/-! ## § 71: Verfügungen bei Feuer und Wassermangel -/

/-- Wer verfügt. -/
inductive Organ where
  | bezirksverwaltungsbehoerde
  | buergermeister
  | buergermeisterStellvertreter
  | ermaechtigterFeuerwehrkommandant
  | andere
  deriving DecidableEq, Repr

/-- Art der Leitung, aus der genommen werden soll. -/
inductive Leitung where
  | keineAusnahme
  | geschlosseneLeitungFremderGemeinde
  | betriebsleitungOeffentlicherEisenbahn
  deriving DecidableEq, Repr

/-- § 71 Abs 1 Satz 2: Nimmt die Ausnahme das Wasser heraus?
    @key p71/abs1/satz2 -/
def ausgenommenesWasser : Leitung → Bool
  | .keineAusnahme => false
  | .geschlosseneLeitungFremderGemeinde => true
  | .betriebsleitungOeffentlicherEisenbahn => true

/-- § 71 Abs 1 Satz 1: Darf dieses Organ die zeitweise Benutzung verfügen? `notlage`: Feuersgefahr oder vorübergehender, dringende Abhilfe erfordernder Wassermangel;
    `bvbAbwartbar`: die Weisung der Bezirksverwaltungsbehörde kann abgewartet werden; `gebotenImOeffentlichenInteresse`: die Verfügung ist durch das öffentliche Interesse geboten.
    @key p71/abs1/satz1 -/
def notverfuegungErlaubt (wer : Organ) (notlage bvbAbwartbar : Bool) (leitung : Leitung) (gebotenImOeffentlichenInteresse : Wertung) : Wertung :=
  (Wertung.ofBool (notlage && !ausgenommenesWasser leitung && (match wer with
    | .bezirksverwaltungsbehoerde => true
    | .andere => false
    | _ => !bvbAbwartbar))).und gebotenImOeffentlichenInteresse

/-- § 71 Abs 2 Satz 1: Besteht ein Anspruch auf Entschädigung? Nur bei erheblichem Schaden, für Eigentümer des Wassers und andere Wasserbenutzungsberechtigte.
    @key p71/abs2/satz1 -/
def anspruchNotnutzung (eigentuemerOderWasserberechtigt : Bool) (erheblicherSchaden : Wertung) : Wertung :=
  (Wertung.ofBool eigentuemerOderWasserberechtigt).und erheblicherSchaden

/-- § 71 Abs 2 Satz 2: Ist der Anspruch rechtzeitig geltend gemacht (drei Monate nach Eintreten des Schadens)?
    @key p71/abs2/satz2 -/
def notnutzungFrist (schadenseintritt eingelangt : Datum) (zurPost : Option Datum) : Wertung :=
  fristgerecht schadenseintritt (Datum.plusMonate schadenseintritt 3) eingelangt zurPost

/-! ## § 72: Betreten und Benutzen -/

/-- Die Zwecke des § 72 Abs 1 lit a bis h, und ein Zweck außerhalb. -/
inductive Zweck72 where
  | instandhaltungGewaesser
  | wasserbauten
  | letztmaligeVorkehrungen
  | gefaehrdungErmitteln
  | verunreinigungBekaempfen
  | gesetzmaessigenZustandHerstellen
  | gewaesserkundlicheEinrichtungen
  | gewaesseraufsicht
  | anderer
  deriving DecidableEq, Repr

/-- § 72 Abs 1 lit a bis h: Nennt das Gesetz den Zweck?
    @key p72/abs1/lita
    @key p72/abs1/litb
    @key p72/abs1/litc
    @key p72/abs1/litd
    @key p72/abs1/lite
    @key p72/abs1/litf
    @key p72/abs1/litg
    @key p72/abs1/lith -/
def zweckNach72 : Zweck72 → Bool
  | .instandhaltungGewaesser => true
  | .wasserbauten => true
  | .letztmaligeVorkehrungen => true
  | .gefaehrdungErmitteln => true
  | .verunreinigungBekaempfen => true
  | .gesetzmaessigenZustandHerstellen => true
  | .gewaesserkundlicheEinrichtungen => true
  | .gewaesseraufsicht => true
  | .anderer => false

/-- Wer dulden soll. -/
inductive Verpflichteter where
  | grundeigentuemer
  | wasserberechtigter
  | fischereiberechtigter
  | sonstige
  deriving DecidableEq, Repr

/-- Was geduldet werden soll. -/
inductive Handlung72 where
  /-- Betreten, Benutzen, Ablagern, Erheben, Untersuchen, Einrichten. -/
  | betretenBenutzen
  /-- Entnahme von Proben, Fischen, Wassertieren, Pflanzen zur Überwachung. -/
  | entnahmeUeberwachung
  /-- Vorübergehendes Einschränken oder Einstellen der Wasserbenutzung. -/
  | wasserbenutzungEinschraenken
  deriving DecidableEq, Repr

/-- § 72 Abs 1 Schlussteil Satz 1 und 2: Wen nennt das Gesetz für welche Duldung?
    @key p72/abs1/s1/satz2 -/
def trifft72 : Verpflichteter → Handlung72 → Bool
  | .grundeigentuemer, .betretenBenutzen => true
  | .grundeigentuemer, .entnahmeUeberwachung => true
  | .wasserberechtigter, _ => true
  | .fischereiberechtigter, .entnahmeUeberwachung => true
  | _, _ => false

/-- § 72 Abs 1 und 4: Ist zu dulden? `dauerndOderSubstanz`: ein dauernder oder substantieller Eingriff; er geht nur nach Abs 4, bei behördlich angeordneten Maßnahmen (§§ 31, 138 Abs 1 und 3) nach lit e und f,
    wenn deren Durchsetzung im Vergleich zu den Nachteilen Dritter überwiegende Vorteile erwarten lässt. Bei lit g (gewässerkundliche Einrichtungen) ist auch ein dauernder Eingriff denkbar, weil das Gesetz den „Bestand“ nennt:
    `offen`. `unbedingtNotwendig`: der Zweck ist nicht anders zu erreichen. Wen Abs 1 nicht nennt (`.sonstige`; unter Abs 4 jedes nicht genannte Recht), bleibt `offen`, wo Genannte zu dulden hätten.
    @key p72/abs1/s1/satz1
    @key p72/abs4/satz1
    @key p72/abs4/satz2 -/
def duldung72 (z : Zweck72) (wer : Verpflichteter) (was : Handlung72) (unbedingtNotwendig : Wertung) (dauerndOderSubstanz behoerdlichAngeordnet : Bool) (ueberwiegendeVorteile : Wertung) : Wertung :=
  if zweckNach72 z then
    let genannt : Wertung :=
      if dauerndOderSubstanz then
        if z = .gewaesserkundlicheEinrichtungen then unbedingtNotwendig.und .offen
        else (Wertung.ofBool (behoerdlichAngeordnet && (z = .verunreinigungBekaempfen || z = .gesetzmaessigenZustandHerstellen))).und (unbedingtNotwendig.und ueberwiegendeVorteile)
      else unbedingtNotwendig
    if trifft72 wer was then genannt
    else if wer = .sonstige || dauerndOderSubstanz then genannt.und .offen
    else .nein
  else .nein

/-- § 72 Abs 1 Schlussteil Satz 3: Sind vermögensrechtliche Nachteile zu ersetzen? Nicht, soweit ein Anspruch auf unentgeltliche Gestattung besteht.
    @key p72/abs1/s1/satz3 -/
def ersatz72 (vermoegensrechtlicherNachteil anspruchAufUnentgeltlicheGestattung : Bool) : Bool :=
  vermoegensrechtlicherNachteil && !anspruchAufUnentgeltlicheGestattung

/-- Ab diesem Tag gilt die gelesene Fassung des § 72 (seit BGBl. I Nr. 82/2003). -/
def fassung72 : Datum := ⟨2003, 12, 22⟩

/-- § 72 Abs 2: Sind die Ersatzansprüche rechtzeitig geltend gemacht (drei Monate ab Kenntnis, „bei sonstigem Verluste“)? Ohne Kenntnis läuft die Frist nicht. Gerechnet wie über § 58 Abs 3
    (`Eingriffe56.ersatzFrist58`); `none`, wenn die Eingaben unmöglich sind (Einlangen vor der Kenntnis oder vor der Aufgabe zur Post).
    @key p72/abs2 -/
def ersatz72Frist (kenntnis : Option Datum) (eingelangt : Datum) (zurPost : Option Datum) : Option Wertung :=
  match kenntnis with
  | none => if (zurPost.map (fun d => Datum.lt eingelangt d)).getD false then none else some .ja
  | some k => Eingriffe56.ersatzFrist58 k eingelangt zurPost

/-- § 72 Abs 4 Satz 3: Sind die nach Abs 1 zu Verpflichtenden vor der Anordnung zu hören?
    @key p72/abs4/satz3 -/
def vorherZuHoeren (anordnungNach31Oder138 dringend : Bool) : Bool := anordnungNach31Oder138 && !dringend

/-! ## Sätze -/

/-- Zwecke außerhalb des § 72, nicht unbedingt Notwendiges und dauernde Eingriffe ohne Abs 4 sind nicht zu dulden; bei lit g und bei nicht Genannten bleibt ein solcher Eingriff offen. -/
theorem wrg_duldung_nur_unbedingt_notwendig :
    duldung72 .wasserbauten .grundeigentuemer .betretenBenutzen .ja false false .nein = .ja ∧
    duldung72 .anderer .grundeigentuemer .betretenBenutzen .ja false false .nein = .nein ∧
    duldung72 .wasserbauten .grundeigentuemer .betretenBenutzen .nein false false .nein = .nein ∧
    duldung72 .wasserbauten .grundeigentuemer .betretenBenutzen .offen false false .nein = .offen ∧
    duldung72 .wasserbauten .grundeigentuemer .betretenBenutzen .ja true true .ja = .nein ∧
    duldung72 .verunreinigungBekaempfen .grundeigentuemer .betretenBenutzen .ja true true .ja = .ja ∧
    duldung72 .gesetzmaessigenZustandHerstellen .grundeigentuemer .betretenBenutzen .ja true true .ja = .ja ∧
    duldung72 .verunreinigungBekaempfen .grundeigentuemer .betretenBenutzen .ja true false .ja = .nein ∧
    duldung72 .verunreinigungBekaempfen .grundeigentuemer .betretenBenutzen .ja true true .nein = .nein ∧
    duldung72 .gewaesserkundlicheEinrichtungen .grundeigentuemer .betretenBenutzen .ja true false .nein = .offen ∧
    duldung72 .gewaesserkundlicheEinrichtungen .grundeigentuemer .betretenBenutzen .nein true false .nein = .nein ∧
    duldung72 .gewaesserkundlicheEinrichtungen .grundeigentuemer .betretenBenutzen .ja false false .nein = .ja ∧
    duldung72 .wasserbauten .sonstige .betretenBenutzen .ja false false .nein = .offen ∧ duldung72 .wasserbauten .sonstige .betretenBenutzen .nein false false .nein = .nein ∧
    duldung72 .wasserbauten .fischereiberechtigter .betretenBenutzen .ja false false .nein = .nein ∧
    duldung72 .verunreinigungBekaempfen .fischereiberechtigter .betretenBenutzen .ja true true .ja = .offen ∧
    duldung72 .verunreinigungBekaempfen .sonstige .betretenBenutzen .ja true true .ja = .offen ∧ duldung72 .wasserbauten .sonstige .betretenBenutzen .ja true true .ja = .nein := by decide

/-- Jeder Zweck der lit a bis h trägt die Duldung. -/
theorem wrg_alle_zwecke72 :
    zweckNach72 .instandhaltungGewaesser = true ∧ zweckNach72 .wasserbauten = true ∧ zweckNach72 .letztmaligeVorkehrungen = true ∧
    zweckNach72 .gefaehrdungErmitteln = true ∧ zweckNach72 .verunreinigungBekaempfen = true ∧ zweckNach72 .gesetzmaessigenZustandHerstellen = true ∧
    zweckNach72 .gewaesserkundlicheEinrichtungen = true ∧ zweckNach72 .gewaesseraufsicht = true ∧ zweckNach72 .anderer = false := by decide

/-- Fischereiberechtigte sind nur für die Entnahmen genannt, andere Personen gar nicht. -/
theorem wrg_wer_duldet :
    trifft72 .fischereiberechtigter .entnahmeUeberwachung = true ∧ trifft72 .fischereiberechtigter .betretenBenutzen = false ∧
    trifft72 .wasserberechtigter .wasserbenutzungEinschraenken = true ∧ trifft72 .grundeigentuemer .wasserbenutzungEinschraenken = false ∧
    trifft72 .grundeigentuemer .entnahmeUeberwachung = true ∧ trifft72 .grundeigentuemer .betretenBenutzen = true ∧ trifft72 .sonstige .betretenBenutzen = false := by decide

/-- Ersatz, Anhörung und die Frist ab Kenntnis. -/
theorem wrg_ersatz_und_anhoerung :
    ersatz72 true false = true ∧ ersatz72 true true = false ∧ ersatz72 false false = false ∧
    vorherZuHoeren true false = true ∧ vorherZuHoeren true true = false ∧ vorherZuHoeren false false = false ∧
    ersatz72Frist none ⟨2030, 1, 1⟩ none = some .ja ∧ ersatz72Frist (some ⟨2026, 2, 10⟩) ⟨2026, 5, 11⟩ none = some .ja ∧
    ersatz72Frist (some ⟨2026, 2, 10⟩) ⟨2026, 5, 12⟩ none = some .nein ∧ ersatz72Frist (some ⟨1999, 12, 31⟩) ⟨2000, 1, 2⟩ none = some .offen ∧
    ersatz72Frist (some ⟨2026, 2, 10⟩) ⟨2026, 2, 9⟩ none = none ∧ ersatz72Frist none ⟨2026, 1, 1⟩ (some ⟨2026, 1, 2⟩) = none ∧
    ersatz72Frist none ⟨2026, 1, 2⟩ (some ⟨2026, 1, 1⟩) = some .ja ∧
    ersatz72Frist none ⟨2026, 5, 11⟩ (some ⟨2026, 5, 11⟩) = some .ja := by decide +kernel

/-- Die Ausnahmen des § 71 und die Ersatzkette der Organe: Bürgermeister, Stellvertreter und ermächtigter Kommandant nur, wenn die Behörde nicht abgewartet werden kann. -/
theorem wrg_notnutzung_befugnis :
    notverfuegungErlaubt .bezirksverwaltungsbehoerde true true .keineAusnahme .ja = .ja ∧
    notverfuegungErlaubt .ermaechtigterFeuerwehrkommandant true false .keineAusnahme .ja = .ja ∧
    notverfuegungErlaubt .buergermeister true false .keineAusnahme .ja = .ja ∧ notverfuegungErlaubt .buergermeisterStellvertreter true false .keineAusnahme .ja = .ja ∧
    notverfuegungErlaubt .ermaechtigterFeuerwehrkommandant true true .keineAusnahme .ja = .nein ∧
    notverfuegungErlaubt .andere true false .keineAusnahme .ja = .nein ∧
    notverfuegungErlaubt .bezirksverwaltungsbehoerde false true .keineAusnahme .ja = .nein ∧
    notverfuegungErlaubt .bezirksverwaltungsbehoerde true true .geschlosseneLeitungFremderGemeinde .ja = .nein ∧
    notverfuegungErlaubt .bezirksverwaltungsbehoerde true true .betriebsleitungOeffentlicherEisenbahn .ja = .nein ∧
    notverfuegungErlaubt .bezirksverwaltungsbehoerde true true .keineAusnahme .nein = .nein ∧
    anspruchNotnutzung true .ja = .ja ∧ anspruchNotnutzung false .ja = .nein ∧ anspruchNotnutzung true .nein = .nein ∧
    notnutzungFrist ⟨2026, 2, 10⟩ ⟨2026, 5, 11⟩ none = .ja ∧ notnutzungFrist ⟨2026, 2, 10⟩ ⟨2026, 5, 12⟩ none = .nein ∧
    notnutzungFrist ⟨1997, 9, 30⟩ ⟨1997, 10, 2⟩ none = .offen := by decide

/-- § 70: Selbsterlöschen, Aufhebung und Rückübereignung an beiden Seiten. -/
theorem wrg_dienstbarkeit_und_rueckuebereignung :
    dienstbarkeitErlischtVonSelbst .nach63bis67 false .ja = .ja ∧ dienstbarkeitErlischtVonSelbst .uebereinkommenImVerfahren false .ja = .ja ∧
    dienstbarkeitErlischtVonSelbst .andere false .ja = .nein ∧ dienstbarkeitErlischtVonSelbst .nach63bis67 true .ja = .nein ∧
    dienstbarkeitErlischtVonSelbst .nach63bis67 false .nein = .nein ∧
    aufhebungVerlangbar .nach63bis67 true .ja .eigentuemerDesBelastetenGutes = .ja ∧ aufhebungVerlangbar .nach63bis67 true .ja .bisherigerWasserberechtigter = .ja ∧
    aufhebungVerlangbar .nach63bis67 true .ja .andereOrganisation = .nein ∧ aufhebungVerlangbar .andere true .ja .eigentuemerDesBelastetenGutes = .nein ∧
    aufhebungVerlangbar .nach63bis67 false .ja .eigentuemerDesBelastetenGutes = .nein ∧
    anspruchsberechtigtRueckuebereignung .fruehererEigentuemer false = true ∧ anspruchsberechtigtRueckuebereignung .erbe false = true ∧
    anspruchsberechtigtRueckuebereignung .dritter false = false ∧ anspruchsberechtigtRueckuebereignung .fruehererEigentuemer true = false ∧
    anspruchsberechtigtRueckuebereignung .eigentuemerDesGutes true = true ∧
    rueckuebereignung true true .erbe false (some ⟨2025, 3, 3⟩) ⟨2026, 3, 3⟩ none = .ja ∧
    rueckuebereignung true true .erbe false (some ⟨2025, 3, 3⟩) ⟨2026, 3, 4⟩ none = .nein ∧
    rueckuebereignung false true .erbe false (some ⟨2025, 3, 3⟩) ⟨2025, 4, 1⟩ none = .nein ∧
    rueckuebereignung true false .erbe false (some ⟨2025, 3, 3⟩) ⟨2025, 4, 1⟩ none = .nein ∧
    rueckuebereignung true true .erbe false none ⟨2025, 4, 1⟩ none = .offen ∧
    rueckuebereignung true true .erbe false (some ⟨1997, 9, 30⟩) ⟨1997, 10, 2⟩ none = .offen := by decide

/-- Kein Widerspruch zu § 29 Abs 5 (`WRG.Erloeschen28`): Für eine Dienstbarkeit nach den §§ 63 bis 67 gibt § 70 Abs 1 Satz 1 dieselbe Antwort. -/
theorem wrg_dienstbarkeit_wie_29 (entbehrlich imGrundbuch : Bool) :
    dienstbarkeitErlischtVonSelbst .nach63bis67 imGrundbuch (Wertung.ofBool entbehrlich) =
      Wertung.ofBool (Erloeschen28.dienstbarkeitErloschenAuszusprechen entbehrlich imGrundbuch) := by
  cases entbehrlich <;> cases imGrundbuch <;> rfl

/-- Am ersten Tag, für den gerechnet wird, gibt es eine Antwort. -/
theorem wrg_fassungstag70 :
    rueckuebereignung true true .erbe false (some ⟨2000, 1, 1⟩) ⟨2000, 3, 1⟩ none = .ja ∧
    notnutzungFrist ⟨2000, 1, 1⟩ ⟨2000, 3, 1⟩ none = .ja ∧
    ersatz72Frist (some ⟨2000, 1, 1⟩) ⟨2000, 3, 1⟩ none = some .ja := by decide +kernel

end AustrianLawLean.WRG.ErloeschenBetreten70
