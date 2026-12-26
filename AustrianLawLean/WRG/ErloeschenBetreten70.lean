import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.WRG.Zwangsrechte60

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
* **§ 72 Abs 1 lit b, VwGH Ro 2017/07/0007** (27. 4. 2017, `ECLI:AT:VWGH:2017:RO2017070007.J02`): »Für die vorübergehende Inanspruchnahme von fremden Grundstücken zur Ausführung und Erhaltung von Wasserbauten sieht § 72 Abs. 1 lit. b WRG 1959 eine Legalservitut vor, die eine Benutzung benachbarter Grundstücke ohne Zustimmung des betroffenen Grundeigentümers und ohne wasserrechtliches Verfahren ermöglicht (vgl. E 17. Dezember 2009, 2007/07/0008).« Die Duldung folgt aus dem Gesetz (`wrg_duldung72`).
* **§ 72, VwGH Ro 2017/07/0007** (27. 4. 2017, `ECLI:AT:VWGH:2017:RO2017070007.J04`): »Die Einräumung eines Zwangsrechtes scheidet für die in § 72 WRG 1959 genannten gesetzlichen Verpflichtungen aus (vgl. E 9. März 2000, 99/07/0094).«
* **§ 72 Abs 1, VwGH Ra 2021/07/0106** (23. 8. 2023, `ECLI:AT:VWGH:2023:RA2021070106.L02`): »Die Duldungspflicht nach § 72 WRG 1959 besteht nur, wenn die Erreichung des (gesetzlich vorgesehenen) Zweckes nicht anders möglich ist.« Zur Wertung `unbedingtNotwendig`.
* **§ 72 Abs 1, VwGH Ra 2021/07/0106** (23. 8. 2023, `ECLI:AT:VWGH:2023:RA2021070106.L01`): »§ 72 WRG 1959 sieht keine Interessenabwägung vor. § 72 Abs. 1 WRG 1959 enthält allerdings eine gesetzliche Einschränkung auf das unbedingt Notwendige (E 25. Juni 2009, 2006/07/0110).«
* **§ 72 Abs 1, VwGH Ra 2022/07/0060** (6. 6. 2024, `ECLI:AT:VWGH:2024:RA2022070060.L03`): Die Duldungspflicht kann durch Bescheid konkretisiert werden; dabei können betroffene Dritte alle Einwendungen erheben. Nicht modelliert (Verfahren).
* **§ 72 Abs 1, OGH RS0109023** (`ECLI:AT:OGH0002:1997:RS0109023`): »Maßnahmen nach § 72 Abs 1 WRG dürfen nur vorübergehend und nicht mit einem Eingriff in die Substanz der belasteten Nutzung verbunden sein« Dauernde und Substanzeingriffe gehen nur nach Abs 4 (`wrg_duldung72`).
* **§ 72 Abs 1, OGH RS0129071** (`ECLI:AT:OGH0002:2013:RS0129071`): »Das durch § 72 Abs 1 WRG eingeräumte Recht zum Betreten und Benützen fremder Grundstücke ist eine Eigentumsbeschränkung (Legalservitut), die im ordentlichen Rechtsweg durchgesetzt werden kann.«
* **§ 72 Abs 1, OGH RS0109022** (`ECLI:AT:OGH0002:1997:RS0109022`): »Durch § 72 Abs 1 WRG sind auch Personen begünstigt, die nicht Träger einer wasserrechtlichen Bewilligung, wohl aber Adressaten eines gesetzlichen oder wasserrechtsbehördlichen Auftrags sind.«

## Spannungen

### Braucht die Legalservitut des § 72 einen Bescheid?

**Art:** Gerichte

**Wortlaut:** § 72 Abs 1 verpflichtet Grundeigentümer und Wasserberechtigte unmittelbar („haben … zu dulden“); ein Bescheid ist nicht genannt, und § 60 Abs 3 nennt nur die lit a bis c.

**Rechtsprechung:** VwGH Ro 2017/07/0007: eine Benutzung ohne Zustimmung »und ohne wasserrechtliches Verfahren«. OGH RS0129071 und RS0045860: vor den ordentlichen Gerichten durchzusetzen. LG RKL0000109 (`ECLI:AT:LG00729:2011:RKL0000109`): »Diese Verpflichtung kann aber rechtens erst aufgrund eines die Duldungsverpflichtung konkret aussprechenden Bescheides umgesetzt werden.«

**Modell:** `wrg_duldung72` rechnet die Duldungspflicht ohne Bescheid, so wie VwGH und OGH; für die Durchsetzung sagt es nichts.

## Befunde

* **Befund in Alltagssprache (`wrg_duldung_nur_unbedingt_notwendig`):** Ihr Grundstück darf für bestimmte Wasserarbeiten betreten werden, aber nur, soweit das unbedingt notwendig ist, und nur vorübergehend.
* **Befund in Alltagssprache (`wrg_dienstbarkeit_wie_29`):** Eine nicht im Grundbuch stehende Dienstbarkeit erlischt mit dem Wasserrecht von selbst, soweit sie nicht mehr gebraucht wird.
* **Notnutzung (`wrg_notnutzung_befugnis`):** Bei Feuersgefahr oder dringendem Wassermangel darf auch ein ermächtigter Feuerwehrkommandant verfügen, wenn man nicht auf die Bezirksverwaltungsbehörde warten kann.

## Annahmen

* Ob die Fristen der §§ 70 bis 72 materielle oder verfahrensrechtliche sind, hat keine der gelesenen Entscheidungen geklärt. Gerechnet wird mit `WRG.Zwangsrechte60.wrg_fristgerecht`.
* Für Fristen, die vor 2000 beginnen (bei § 72 Abs 2 vor dem 22. Dezember 2003), ist das Ergebnis `offen`.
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
def wrg_dienstbarkeitErlischtVonSelbst (h : Herkunft) (imGrundbuch : Bool) (entbehrlich : Wertung) : Wertung :=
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
def wrg_aufhebungVerlangbar (h : Herkunft) (imGrundbuch : Bool) (entbehrlich : Wertung) (wer : Verlangender) : Wertung :=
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
def wrg_anspruchsberechtigtRueckuebereignung (wer : Antragsteller) (gehoerteZuWirtschaftlicherEinheit : Bool) : Bool :=
  if gehoerteZuWirtschaftlicherEinheit then wer = .eigentuemerDesGutes
  else wer = .fruehererEigentuemer || wer = .erbe

/-- § 70 Abs 2: Ist der Antrag auf Rückübereignung berechtigt und rechtzeitig? `uebertragenImVerfahren`: durch Enteignungsbescheid oder gütliche Vereinbarung anlässlich des Verfahrens für eine
    Wasseranlage; `verstaendigung`: Tag der behördlichen Verständigung vom Erlöschen. Ohne sie läuft die Frist nicht an; ob der Antrag dann schon zulässig ist, sagt das Gesetz nicht.
    @key p70/abs2/satz1 -/
def wrg_rueckuebereignung (uebertragenImVerfahren wasserrechtErloschen : Bool) (wer : Antragsteller) (gehoerteZuWirtschaftlicherEinheit : Bool) (verstaendigung : Option Datum) (eingelangt : Datum)
    (zurPost : Option Datum) : Wertung :=
  if uebertragenImVerfahren && wasserrechtErloschen && wrg_anspruchsberechtigtRueckuebereignung wer gehoerteZuWirtschaftlicherEinheit then
    match verstaendigung with
    | none => .offen
    | some v => wrg_fristgerecht v (Datum.plusMonate v 12) eingelangt zurPost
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
def wrg_ausgenommenesWasser : Leitung → Bool
  | .keineAusnahme => false
  | .geschlosseneLeitungFremderGemeinde => true
  | .betriebsleitungOeffentlicherEisenbahn => true

/-- § 71 Abs 1 Satz 1: Darf dieses Organ die zeitweise Benutzung verfügen? `notlage`: Feuersgefahr oder vorübergehender, dringende Abhilfe erfordernder Wassermangel;
    `bvbAbwartbar`: die Weisung der Bezirksverwaltungsbehörde kann abgewartet werden; `gebotenImOeffentlichenInteresse`: die Verfügung ist durch das öffentliche Interesse geboten.
    @key p71/abs1/satz1 -/
def wrg_notverfuegungErlaubt (wer : Organ) (notlage bvbAbwartbar : Bool) (leitung : Leitung) (gebotenImOeffentlichenInteresse : Wertung) : Wertung :=
  (Wertung.ofBool (notlage && !wrg_ausgenommenesWasser leitung && (match wer with
    | .bezirksverwaltungsbehoerde => true
    | .andere => false
    | _ => !bvbAbwartbar))).und gebotenImOeffentlichenInteresse

/-- § 71 Abs 2 Satz 1: Besteht ein Anspruch auf Entschädigung? Nur bei erheblichem Schaden, für Eigentümer des Wassers und andere Wasserbenutzungsberechtigte.
    @key p71/abs2/satz1 -/
def wrg_anspruchNotnutzung (eigentuemerOderWasserberechtigt : Bool) (erheblicherSchaden : Wertung) : Wertung :=
  (Wertung.ofBool eigentuemerOderWasserberechtigt).und erheblicherSchaden

/-- § 71 Abs 2 Satz 2: Ist der Anspruch rechtzeitig geltend gemacht (drei Monate nach Eintreten des Schadens)?
    @key p71/abs2/satz2 -/
def wrg_notnutzungFrist (schadenseintritt eingelangt : Datum) (zurPost : Option Datum) : Wertung :=
  wrg_fristgerecht schadenseintritt (Datum.plusMonate schadenseintritt 3) eingelangt zurPost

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
def wrg_zweckNach72 : Zweck72 → Bool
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

/-- § 72 Abs 1 Schlussteil Satz 1 und 2: Wen trifft welche Duldung?
    @key p72/abs1/s1/satz2 -/
def wrg_trifft72 : Verpflichteter → Handlung72 → Bool
  | .grundeigentuemer, .betretenBenutzen => true
  | .grundeigentuemer, .entnahmeUeberwachung => true
  | .wasserberechtigter, _ => true
  | .fischereiberechtigter, .entnahmeUeberwachung => true
  | _, _ => false

/-- § 72 Abs 1 und 4: Ist zu dulden? `dauerndOderSubstanz`: ein dauernder oder substantieller Eingriff; er geht nur nach Abs 4, bei behördlich angeordneten Maßnahmen (§§ 31, 138 Abs 1 und 3) nach lit e und f,
    wenn deren Durchsetzung im Vergleich zu den Nachteilen Dritter überwiegende Vorteile erwarten lässt. `unbedingtNotwendig`: der Zweck ist nicht anders zu erreichen.
    @key p72/abs1/s1/satz1
    @key p72/abs4/satz1
    @key p72/abs4/satz2 -/
def wrg_duldung72 (z : Zweck72) (wer : Verpflichteter) (was : Handlung72) (unbedingtNotwendig : Wertung) (dauerndOderSubstanz behoerdlichAngeordnet : Bool) (ueberwiegendeVorteile : Wertung) : Wertung :=
  if wrg_zweckNach72 z && wrg_trifft72 wer was then
    if dauerndOderSubstanz then
      (Wertung.ofBool (behoerdlichAngeordnet && (z = .verunreinigungBekaempfen || z = .gesetzmaessigenZustandHerstellen))).und (unbedingtNotwendig.und ueberwiegendeVorteile)
    else unbedingtNotwendig
  else .nein

/-- § 72 Abs 1 Schlussteil Satz 3: Sind vermögensrechtliche Nachteile zu ersetzen? Nicht, soweit ein Anspruch auf unentgeltliche Gestattung besteht.
    @key p72/abs1/s1/satz3 -/
def wrg_ersatz72 (vermoegensrechtlicherNachteil anspruchAufUnentgeltlicheGestattung : Bool) : Bool :=
  vermoegensrechtlicherNachteil && !anspruchAufUnentgeltlicheGestattung

/-- Ab diesem Tag gilt die gelesene Fassung des § 72. -/
def wrg_fassung72 : Datum := ⟨2003, 12, 22⟩

/-- § 72 Abs 2: Sind die Ersatzansprüche rechtzeitig geltend gemacht (drei Monate ab Kenntnis, „bei sonstigem Verluste“)? Ohne Kenntnis läuft die Frist nicht.
    @key p72/abs2 -/
def wrg_ersatz72Frist (kenntnis : Option Datum) (eingelangt : Datum) (zurPost : Option Datum) : Wertung :=
  match kenntnis with
  | none => .ja
  | some k => if Datum.lt k wrg_fassung72 then .offen else wrg_fristgerecht k (Datum.plusMonate k 3) eingelangt zurPost

/-- § 72 Abs 4 Satz 3: Sind die nach Abs 1 zu Verpflichtenden vor der Anordnung zu hören?
    @key p72/abs4/satz3 -/
def wrg_vorherZuHoeren (anordnungNach31Oder138 dringend : Bool) : Bool := anordnungNach31Oder138 && !dringend

/-! ## Sätze -/

/-- Zwecke außerhalb des § 72, nicht unbedingt Notwendiges und dauernde Eingriffe ohne Abs 4 sind nicht zu dulden. -/
theorem wrg_duldung_nur_unbedingt_notwendig :
    wrg_duldung72 .wasserbauten .grundeigentuemer .betretenBenutzen .ja false false .nein = .ja ∧
    wrg_duldung72 .anderer .grundeigentuemer .betretenBenutzen .ja false false .nein = .nein ∧
    wrg_duldung72 .wasserbauten .grundeigentuemer .betretenBenutzen .nein false false .nein = .nein ∧
    wrg_duldung72 .wasserbauten .grundeigentuemer .betretenBenutzen .offen false false .nein = .offen ∧
    wrg_duldung72 .wasserbauten .grundeigentuemer .betretenBenutzen .ja true true .ja = .nein ∧
    wrg_duldung72 .verunreinigungBekaempfen .grundeigentuemer .betretenBenutzen .ja true true .ja = .ja ∧
    wrg_duldung72 .gesetzmaessigenZustandHerstellen .grundeigentuemer .betretenBenutzen .ja true true .ja = .ja ∧
    wrg_duldung72 .verunreinigungBekaempfen .grundeigentuemer .betretenBenutzen .ja true false .ja = .nein ∧
    wrg_duldung72 .verunreinigungBekaempfen .grundeigentuemer .betretenBenutzen .ja true true .nein = .nein := by decide

/-- Jeder Zweck der lit a bis h trägt die Duldung. -/
theorem wrg_alle_zwecke72 :
    wrg_zweckNach72 .instandhaltungGewaesser = true ∧ wrg_zweckNach72 .wasserbauten = true ∧ wrg_zweckNach72 .letztmaligeVorkehrungen = true ∧
    wrg_zweckNach72 .gefaehrdungErmitteln = true ∧ wrg_zweckNach72 .verunreinigungBekaempfen = true ∧ wrg_zweckNach72 .gesetzmaessigenZustandHerstellen = true ∧
    wrg_zweckNach72 .gewaesserkundlicheEinrichtungen = true ∧ wrg_zweckNach72 .gewaesseraufsicht = true ∧ wrg_zweckNach72 .anderer = false := by decide

/-- Fischereiberechtigte dulden nur die Entnahmen, andere Personen nichts nach dieser Bestimmung. -/
theorem wrg_wer_duldet :
    wrg_trifft72 .fischereiberechtigter .entnahmeUeberwachung = true ∧ wrg_trifft72 .fischereiberechtigter .betretenBenutzen = false ∧
    wrg_trifft72 .wasserberechtigter .wasserbenutzungEinschraenken = true ∧ wrg_trifft72 .grundeigentuemer .wasserbenutzungEinschraenken = false ∧
    wrg_trifft72 .grundeigentuemer .entnahmeUeberwachung = true ∧ wrg_trifft72 .grundeigentuemer .betretenBenutzen = true ∧ wrg_trifft72 .sonstige .betretenBenutzen = false := by decide

/-- Ersatz, Anhörung und die Frist ab Kenntnis. -/
theorem wrg_ersatz_und_anhoerung :
    wrg_ersatz72 true false = true ∧ wrg_ersatz72 true true = false ∧ wrg_ersatz72 false false = false ∧
    wrg_vorherZuHoeren true false = true ∧ wrg_vorherZuHoeren true true = false ∧ wrg_vorherZuHoeren false false = false ∧
    wrg_ersatz72Frist none ⟨2030, 1, 1⟩ none = .ja ∧ wrg_ersatz72Frist (some ⟨2026, 2, 10⟩) ⟨2026, 5, 11⟩ none = .ja ∧
    wrg_ersatz72Frist (some ⟨2026, 2, 10⟩) ⟨2026, 5, 12⟩ none = .nein ∧ wrg_ersatz72Frist (some ⟨2003, 12, 21⟩) ⟨2004, 1, 2⟩ none = .offen := by decide

/-- Die Ausnahmen des § 71 und die Ersatzkette der Organe: Bürgermeister, Stellvertreter und ermächtigter Kommandant nur, wenn die Behörde nicht abgewartet werden kann. -/
theorem wrg_notnutzung_befugnis :
    wrg_notverfuegungErlaubt .bezirksverwaltungsbehoerde true true .keineAusnahme .ja = .ja ∧
    wrg_notverfuegungErlaubt .ermaechtigterFeuerwehrkommandant true false .keineAusnahme .ja = .ja ∧
    wrg_notverfuegungErlaubt .buergermeister true false .keineAusnahme .ja = .ja ∧ wrg_notverfuegungErlaubt .buergermeisterStellvertreter true false .keineAusnahme .ja = .ja ∧
    wrg_notverfuegungErlaubt .ermaechtigterFeuerwehrkommandant true true .keineAusnahme .ja = .nein ∧
    wrg_notverfuegungErlaubt .andere true false .keineAusnahme .ja = .nein ∧
    wrg_notverfuegungErlaubt .bezirksverwaltungsbehoerde false true .keineAusnahme .ja = .nein ∧
    wrg_notverfuegungErlaubt .bezirksverwaltungsbehoerde true true .geschlosseneLeitungFremderGemeinde .ja = .nein ∧
    wrg_notverfuegungErlaubt .bezirksverwaltungsbehoerde true true .betriebsleitungOeffentlicherEisenbahn .ja = .nein ∧
    wrg_notverfuegungErlaubt .bezirksverwaltungsbehoerde true true .keineAusnahme .nein = .nein ∧
    wrg_anspruchNotnutzung true .ja = .ja ∧ wrg_anspruchNotnutzung false .ja = .nein ∧ wrg_anspruchNotnutzung true .nein = .nein ∧
    wrg_notnutzungFrist ⟨2026, 2, 10⟩ ⟨2026, 5, 11⟩ none = .ja ∧ wrg_notnutzungFrist ⟨2026, 2, 10⟩ ⟨2026, 5, 12⟩ none = .nein ∧
    wrg_notnutzungFrist ⟨1997, 9, 30⟩ ⟨1997, 10, 2⟩ none = .offen := by decide

/-- § 70: Selbsterlöschen, Aufhebung und Rückübereignung an beiden Seiten. -/
theorem wrg_dienstbarkeit_und_rueckuebereignung :
    wrg_dienstbarkeitErlischtVonSelbst .nach63bis67 false .ja = .ja ∧ wrg_dienstbarkeitErlischtVonSelbst .uebereinkommenImVerfahren false .ja = .ja ∧
    wrg_dienstbarkeitErlischtVonSelbst .andere false .ja = .nein ∧ wrg_dienstbarkeitErlischtVonSelbst .nach63bis67 true .ja = .nein ∧
    wrg_dienstbarkeitErlischtVonSelbst .nach63bis67 false .nein = .nein ∧
    wrg_aufhebungVerlangbar .nach63bis67 true .ja .eigentuemerDesBelastetenGutes = .ja ∧ wrg_aufhebungVerlangbar .nach63bis67 true .ja .bisherigerWasserberechtigter = .ja ∧
    wrg_aufhebungVerlangbar .nach63bis67 true .ja .andereOrganisation = .nein ∧ wrg_aufhebungVerlangbar .andere true .ja .eigentuemerDesBelastetenGutes = .nein ∧
    wrg_aufhebungVerlangbar .nach63bis67 false .ja .eigentuemerDesBelastetenGutes = .nein ∧
    wrg_anspruchsberechtigtRueckuebereignung .fruehererEigentuemer false = true ∧ wrg_anspruchsberechtigtRueckuebereignung .erbe false = true ∧
    wrg_anspruchsberechtigtRueckuebereignung .dritter false = false ∧ wrg_anspruchsberechtigtRueckuebereignung .fruehererEigentuemer true = false ∧
    wrg_anspruchsberechtigtRueckuebereignung .eigentuemerDesGutes true = true ∧
    wrg_rueckuebereignung true true .erbe false (some ⟨2025, 3, 3⟩) ⟨2026, 3, 3⟩ none = .ja ∧
    wrg_rueckuebereignung true true .erbe false (some ⟨2025, 3, 3⟩) ⟨2026, 3, 4⟩ none = .nein ∧
    wrg_rueckuebereignung false true .erbe false (some ⟨2025, 3, 3⟩) ⟨2025, 4, 1⟩ none = .nein ∧
    wrg_rueckuebereignung true false .erbe false (some ⟨2025, 3, 3⟩) ⟨2025, 4, 1⟩ none = .nein ∧
    wrg_rueckuebereignung true true .erbe false none ⟨2025, 4, 1⟩ none = .offen ∧
    wrg_rueckuebereignung true true .erbe false (some ⟨1997, 9, 30⟩) ⟨1997, 10, 2⟩ none = .offen := by decide

/-- Kein Widerspruch zu § 29 Abs 5 (`WRG.Erloeschen28`): Für eine Dienstbarkeit nach den §§ 63 bis 67 gibt § 70 Abs 1 Satz 1 dieselbe Antwort. -/
theorem wrg_dienstbarkeit_wie_29 (entbehrlich imGrundbuch : Bool) :
    wrg_dienstbarkeitErlischtVonSelbst .nach63bis67 imGrundbuch (Wertung.ofBool entbehrlich) =
      Wertung.ofBool (Erloeschen28.dienstbarkeitErloschenAuszusprechen entbehrlich imGrundbuch) := by
  cases entbehrlich <;> cases imGrundbuch <;> rfl

/-- Am ersten Tag, für den gerechnet wird, gibt es eine Antwort. -/
theorem wrg_fassungstag70 :
    wrg_rueckuebereignung true true .erbe false (some ⟨2000, 1, 1⟩) ⟨2000, 3, 1⟩ none = .ja ∧
    wrg_notnutzungFrist ⟨2000, 1, 1⟩ ⟨2000, 3, 1⟩ none = .ja ∧
    wrg_ersatz72Frist (some ⟨2003, 12, 22⟩) ⟨2004, 3, 1⟩ none = .ja := by decide

end AustrianLawLean.WRG.ErloeschenBetreten70
