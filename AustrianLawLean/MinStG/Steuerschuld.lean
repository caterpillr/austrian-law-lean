import AustrianLawLean.MinStG.Steuersaetze

/-!
# Mineralölsteuer: Steuergegenstand, Entstehung, Schuldner, Befreiungen und Erstattung (§§ 1, 4, 5, 21, 22, 43 MinStG 2022)

Fassung: RIS, geltende Fassung vom 7. Dezember 2026, CC BY 4.0. Mineralölsteuergesetz 2022 (MinStG 2022, früher
Mineralölsteuergesetz 1995, BGBl. Nr. 630/1994) § 1 (`NOR40240627`), § 4 (`NOR40240631`), § 5 (`NOR40219014`), § 9
(`NOR40262616`), § 10 (`NOR40218401`), § 21 (`NOR40240632`), § 22 (`NOR40262617`), § 43 (`NOR40240649`). Alle Bestimmungen
sind am 2. Jänner 2027 unverändert (dieselben Dokumentnummern); geändert wird zum 1. Jänner 2027 nur das Auslaufen des § 64
(siehe `Steuersaetze`).

## Zitate

* **§ 1 Abs 1 und 2 MinStG 2022:** „(1) Mineralöl, Kraftstoffe und Heizstoffe, die im Steuergebiet hergestellt oder in das
  Steuergebiet eingebracht werden, unterliegen einer Verbrauchsteuer (Mineralölsteuer).. (2) Steuergebiet im Sinne dieses
  Bundesgesetzes ist das Bundesgebiet, ausgenommen das Gebiet der Ortsgemeinden Jungholz (Tirol) und Mittelberg (Vorarlberg).“
* **§ 21 Abs 1 Z 1, 5, 6, 7 MinStG 2022:** „Soweit in diesem Bundesgesetz nicht anderes bestimmt ist, entsteht die Steuerschuld
  dadurch, 1. dass Mineralöl aus einem Steuerlager weggebracht wird, ohne dass sich ein weiteres Steueraussetzungsverfahren
  (§ 25) oder Zollverfahren ausgenommen das Verfahren der Überlassung zum zollrechtlich freien Verkehr und das Ausfuhrverfahren
  anschließt, oder dadurch, dass es in einem Steuerlager zum Verbrauch entnommen wird (Entnahme in den steuerrechtlich freien
  Verkehr); […] 5. daß ein Kraftstoff oder ein Heizstoff im Steuergebiet erstmals zur Verwendung als Treibstoff oder zum
  Verheizen abgegeben wird; durch eine Verwendung nach dieser Abgabe und in jenen Fällen, in denen der Kraftstoff oder
  Heizstoff in einem Steuerlager zur Herstellung von Mineralöl einem solchen beigemischt wird, entsteht keine Steuerschuld;
  6. daß ein Kraftstoff oder ein Heizstoff, für den noch keine Steuerschuld entstanden ist, im Steuergebiet als Treibstoff oder
  zum Verheizen verwendet wird, es sei denn, diese Verwendung ist steuerfrei; 7. dass Mineralöl eingeführt wird, ohne dass sich
  am Ort der Einfuhr ein Steueraussetzungsverfahren anschließt;“
* **§ 21 Abs 2, 3 und 5 Satz 1 MinStG 2022:** „(2) Ist für Mineralöle die Steuerschuld nicht auf Grund einer sonstigen
  Bestimmung dieses Bundesgesetzes entstanden, so entsteht sie dadurch, daß die Mineralöle im Steuergebiet als Treibstoff oder
  zum Verheizen verwendet werden, es sei denn, diese Verwendung ist steuerfrei. (3) Wird Mineralöl ohne Bewilligung hergestellt
  (§ 26), entsteht die Steuerschuld mit der Herstellung des Mineralöls. […] (5) Die Steuerschuld entsteht nicht, wenn das
  Mineralöl auf Grund seiner Beschaffenheit oder in Folge unvorhersehbarer Ereignisse oder höherer Gewalt vollständig zerstört
  oder unwiederbringlich verloren gegangen ist.“
* **§ 21 Abs 6 Z 1, 4, 5 MinStG 2022:** „Die Steuerschuld entsteht 1. in den Fällen des Abs. 1 Z 1 im Zeitpunkt der Entnahme in
  den freien Verkehr; […] 4. in den Fällen des Abs. 1 Z 5 im Zeitpunkt der Abgabe; 5. in den Fällen des Abs. 1 Z 7 im Zeitpunkt
  der Überführung des Mineralöls in den zoll- und steuerrechtlich freien Verkehr;“
* **§ 22 Abs 1 Z 1, 4, 5, 6 und Abs 2 MinStG 2022:** „Steuerschuldner ist oder sind 1. in den Fällen des § 21 Abs. 1 Z 1 der
  Inhaber des Steuerlagers, daneben bei einer unrechtmäßigen Wegbringung oder Entnahme die Person, die das Mineralöl
  weggebracht oder entnommen hat oder in deren Namen das Mineralöl weggebracht oder entnommen wurde, sowie jede Person, die an
  der unrechtmäßigen Wegbringung oder Entnahme beteiligt war; […] 4. in den Fällen des § 21 Abs. 1 Z 4 und 6 sowie des § 21
  Abs. 2 der Verwender, der Lieferer oder derjenige, der das steuerfrei bezogene Mineralöl oder die steuerfrei bezogenen
  Kraftstoffe oder Heizstoffe zu einem nicht begünstigten Zweck abgibt oder verwendet; 5. in den Fällen des § 21 Abs. 1 Z 5, wenn
  der Kraftstoff oder der Heizstoff im Rahmen eines Betriebes abgegeben wird, dessen Geschäftsleitung sich im Steuergebiet
  befindet, der Inhaber dieses Betriebes; ist dies nicht der Fall, die Person, auf deren Veranlassung die Abgabe erfolgt oder der
  Verwender; 6. in den Fällen des § 21 Abs. 1 Z 7 die Person, die nach den Zollvorschriften verpflichtet ist, das Mineralöl
  anzumelden oder in deren Namen das Mineralöl angemeldet wird, im Falle einer indirekten Vertretung auch die Person, in deren
  Auftrag die Zollanmeldung abgegeben wird; […] (2) Schulden mehrere Personen die Steuer, so sind diese gesamtschuldnerisch zur
  Erfüllung dieser Schuld verpflichtet.“
* **§ 4 Abs 1 Z 1, 2 und 7 MinStG 2022:** „Von der Mineralölsteuer sind befreit: 1. Mineralöl, das als Luftfahrtbetriebsstoff an
  Luftfahrtunternehmen aus Steuerlagern oder Zolllagern abgegeben wird und unmittelbar der entgeltlichen Erbringung von
  Luftfahrt-Dienstleistungen dient; […] 2. Mineralöl, das als Schiffsbetriebsstoff an Schiffahrtunternehmen für die
  gewerbsmäßige Beförderung von Personen oder Sachen (einschließlich Werksverkehr) auf der Donau, dem Bodensee oder auf dem
  Neusiedlersee aus Steuerlagern oder Zollagern abgegeben wird und Kraftstoffe, die an solche Unternehmen zum Einsatz zu diesen
  Zwecken auf diesen Gewässern abgegeben werden; wird als Schiffsbetriebsstoff Gasöl verwendet, ist eine steuerfreie Abgabe nur
  zulässig, wenn gekennzeichnetes Gasöl gemäß § 9 abgegeben wird; […] 7. Mineralöl ausschließlich aus biogenen Stoffen, auch
  wenn diesen Kleinstmengen anderer Stoffe zum Verbessern oder Denaturieren beigemischt wurden, wobei im Falle von Bio-ETBE die
  Befreiung auf einen Anteil in Höhe von 37% und im Falle von Bio-MTBE auf einen Anteil von 22% beschränkt ist;“
* **§ 4 Abs 1 Z 5 lit a, Z 10 MinStG 2022:** „5. Mineralöl, Kraftstoffe oder Heizstoffe, a) die zu Heizzwecken für Missionsräume
  oder zum Betrieb von Dienstfahrzeugen an im Steuergebiet befindliche diplomatische oder konsularische Vertretungen fremder
  Staaten gegenüber der Republik Österreich […] soweit Gegenseitigkeit gewährleistet ist; […] 10. verflüssigtes Erdgas
  (Unterposition 2711 11 00 der Kombinierten Nomenklatur) sowie verflüssigtes Biogas, die die Nachhaltigkeitskriterien der
  Kraftstoffverordnung 2012 oder sonstiger Normen zur Umsetzung der Richtlinie (EU) 2018/2001 zur Förderung der Nutzung von
  Energie aus erneuerbaren Quellen, ABl. Nr. L 328 vom 21.12.2018, S. 82, erfüllt;“
* **§ 4 Abs 3 MinStG 2022:** „Gewerbsmäßigkeit im Sinne des Abs. 1 Z 1 und 2 liegt vor, wenn die mit Luft- oder
  Wasserfahrzeugen gegen Entgelt ausgeübte Tätigkeit mit Gewinnerzielungsabsicht betrieben wird und der Unternehmer auf eigenes
  Risiko und eigene Verantwortung handelt.“
* **§ 5 Abs 1 Z 3, Abs 3 und Abs 6 MinStG 2022:** „(1) Die entrichtete Steuer wird auf Antrag erstattet oder vergütet […] 3. für
  nachweislich im Steuergebiet versteuerte Kraftstoffe, Heizstoffe, Heizöle oder Flüssiggase, die im Steuergebiet zu einem Zweck
  verwendet worden sind, für den ein niedrigerer als der der Besteuerung zugrunde gelegte Steuersatz vorgesehen ist. In diesen
  Fällen ist nur die Steuerdifferenz zu erstatten oder zu vergüten; […] (3) Wurde für Mineralöle, Kraftstoffe oder Heizstoffe, die
  nach § 4 Abs. 1 Z 2 bis 8 steuerfrei sind, die Mineralölsteuer entrichtet, so ist sie, außer in den Fällen des § 4 Abs. 1 Z 5
  und 7, auf Antrag des Steuerschuldners zu erstatten. […] (6) Erstattungs- und Vergütungsanträge sind nur für volle
  Kalendermonate zulässig. Sie sind bei sonstigem Verlust des Anspruchs bis zum Ablauf des auf die Aufnahme oder die Verwendung
  des Mineralöls, Kraftstoffs oder Heizstoffs folgenden Kalenderjahres zu stellen.“
* **§ 5 Abs 3a MinStG 2022:** „Wurde für Mineralöle, die nach § 4 Abs. 1 Z 1 steuerfrei sind, die Mineralölsteuer entrichtet, so
  ist sie auf Antrag des Verwenders zu vergüten.“
* **§ 10 Abs 1 Satz 1 MinStG 2022:** „Wer gekennzeichnetes Gasöl verbotswidrig verwendet (§ 9 Abs. 6) oder behandelt (§ 9 Abs. 9),
  hat für die verbotswidrig verwendeten oder behandelten Mengen den Unterschiedsbetrag zwischen der nicht ermäßigten und der nach
  § 3 Abs. 1 Z 5 ermäßigten Mineralölsteuer zu entrichten (Nachversteuerung).“
* **§ 43 Abs 1 und 2 MinStG 2022:** „(1) Mineralöl, das eine natürliche Person für den eigenen Bedarf in einem anderen
  Mitgliedstaat im steuerrechtlich freien Verkehr erwirbt und selbst in das Steuergebiet verbringt, ist steuerfrei, wenn dieses
  für private und nicht für gewerbliche Zwecke bestimmt ist. Die Steuerfreiheit ist jedoch ausgeschlossen für 1. Heizöle und
  2. Treibstoffe, die in anderen Behältnissen als dem Hauptbehälter des Fahrzeugs oder dem Reservebehälter befördert werden. […]
  (2) Die Steuerschuld für Mineralöl, das nicht steuerfrei ist, entsteht mit dem Verbringen in das Steuergebiet. Steuerschuldner ist
  die natürliche Person, die das Mineralöl in das Steuergebiet verbringt oder durch einen nicht gewerblich tätig werdenden
  Beförderer verbringen läßt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "MinStG 1995 §21" --gericht Vwgh` (5 Treffer), `"MinStG 1995 §22"` (5 Treffer) und
`"MinStG 1995 §4"` (26 Treffer, die ersten zehn gesehen), jeweils gesichtet. Die Rechtssätze beziehen sich auf die Fassung vor
BGBl. I Nr. 227/2021: Die Ziffern im Wortlaut der Rechtssätze sind die der alten Fassung (§ 22 Abs 1 Z 4 alt ist § 22 Abs 1 Z 5
neu: Abgabe eines Kraftstoffs; § 21 Abs 6 alt ist § 21 Abs 8 neu: Verwendung als Treibstoff). Das ist ein Hinweis aus dem
Vergleich der Wortlaute, nicht Aussage der Rechtssätze.

* VwGH Ro 2023/16/0006, 27. März 2025, `ECLI:AT:VWGH:2025:RO2023160006.J02`: „§ 4 Abs. 1 Z 1 MinStG sieht die Abgabe aus einem
  Steuer- oder Zolllager als Voraussetzung der Steuerbefreiung vor. Der Inhaber des Steuerlagers wird in den Fällen des § 21
  Abs. 1 Z 1 MinStG (Entnahme in den freien Verkehr) gemäß § 22 Abs. 1 Z 1 MinStG Steuerschuldner.“ Das Modell übernimmt beides
  (`befreiung_luftfahrt_nur_aus_steuerlager`, `entnahme_schuldner_nur_steuerlagerinhaber`).
* VwGH Ro 2014/16/0070, 16. Dezember 2014, `ECLI:AT:VWGH:2014:RO2014160070.J01`: „Wenn der in Rede stehende Kraftstoff aus dem Tank
  der Tankstellenbetreiberin durch die mit "Diesel" gekennzeichnete Zapfsäule in einen Behälter des Kunden abgefüllt würde, würde
  dieser Kraftstoff als Treibstoff abgegeben; wenn dieser Behälter mit einem Motor in Verbindung stünde, würde der Kraftstoff
  bereits als Treibstoff verwendet (§ 21 Abs. 6 MinStG).“ Die Ware war ein Erzeugnis der Unterposition 2710 19 99 (Schmieröl und andere Öle,
  80 % Diesel): Der VwGH behandelt sie als „anderes Mineralöl“ nach § 2 Abs 8, auf das nach Satz 2 die Bestimmungen über Kraftstoffe
  anzuwenden sind (Entscheidungstext, ECLI `…RO2014160070.L00`, nicht der Rechtssatz). Das betrifft also nicht Diesel der Unterposition
  2710 19 43, der unter § 2 Abs 8 Z 2 fällt; die Übertragung auf ihn wäre **Analogie** und wird nicht gezogen: Bei Diesel entsteht
  die Steuerschuld nach dem Wortlaut bei der Entnahme aus dem Steuerlager, nicht an der Zapfsäule.
* VwGH Ra 2016/16/0087, 30. Mai 2017, `ECLI:AT:VWGH:2017:RA2016160087.L07`: „Ist der Steuerschuldner gemäß § 22 Abs. 1 Z 4 MinStG
  der Verwender (wenn Kraftstoff nicht im Rahmen eines Betriebes abgegeben wird, dessen Geschäftsleitung sich im Steuergebiet
  befindet, somit wenn der Kraftstoff nicht im Rahmen eines Betriebes, sondern durch einen "Privaten" oder im Rahmen eines
  Betriebes, dessen Geschäftsleitung sich nicht im Steuergebiet befindet, abgegeben wird), so legt das MinStG für diesen Verwender
  keine Anmeldefrist fest und wird für diesen Verwender im MinStG keine (besondere) Zahlungsfrist bestimmt.“ (nur zur Einordnung
  der Z 5 neu; Fristen sind nicht modelliert.)

## Befunde

* **Der Autofahrer schuldet bei Diesel und Benzin aus einem Steuerlager keine Mineralölsteuer
  (`entnahme_schuldner_nur_steuerlagerinhaber`, `tankkunde_nicht_schuldner_bei_entnahme`):** Wird Mineralöl rechtmäßig aus
  einem Steuerlager entnommen (§ 21 Abs 1 Z 1), schuldet nur der Steuerlagerinhaber die Steuer (§ 22 Abs 1 Z 1). Dass die
  Steuer im Zapfsäulenpreis steckt, ist Preisgestaltung (Überwälzung), keine Steuerschuld des Kunden. Bei Kraftstoffen nach
  § 2 Abs 2 (Z 5) schuldet sie der Betriebsinhaber; ein Verwender schuldet sie nur, wenn die Abgabe nicht in einem Betrieb mit
  Geschäftsleitung im Steuergebiet erfolgt (`privater_verwender_schuldet_nur_ohne_betrieb`).
* **Maßgeblich ist der Zeitpunkt der Entnahme, nicht der der Abgabe an der Tankstelle (`zeitpunkt_entnahme`):** Der Wortlaut
  (§ 21 Abs 6 Z 1) knüpft an die Entnahme in den freien Verkehr an; damit entscheidet dieser Monat über den Satz
  (`Steuersaetze.satzAm`).
* **Privat aus dem Ausland: im Hauptbehälter steuerfrei, im Kanister nicht (`privat_hauptbehaelter_frei`,
  `privat_kanister_nicht_frei`):** Treibstoff, den eine natürliche Person für den eigenen Bedarf in einem anderen Mitgliedstaat
  im steuerrechtlich freien Verkehr erwirbt und selbst ins Steuergebiet bringt, ist steuerfrei, im Hauptbehälter und im
  Reservebehälter des Fahrzeugs; für andere Behältnisse nicht, und Heizöl nie. Wo die Grenze zwischen „Reservebehälter“ und
  Kanister liegt, sagt das Gesetz nicht; das Modell nimmt die Art des Behältnisses als Eingabe.
* **Die Steuerfreiheit der Luftfahrt hängt an der Abgabe aus dem Steuerlager an ein Luftfahrtunternehmen und an der
  gewerbsmäßigen Dienstleistung (`befreiung_luftfahrt_nur_aus_steuerlager`, `kein_gewinn_keine_befreiung`):** Wer ohne Gewinnerzielungsabsicht
  fliegt (Hobby), erfüllt Abs 3 nicht und ist nicht befreit; das gilt nach dem Wortlaut auch für das Luftfahrtunternehmen,
  wenn die Tätigkeit nicht mit Gewinnerzielungsabsicht betrieben wird.
* **Bei Bio-ETBE und Bio-MTBE ist nur ein Teil befreit (`biogen_befreiter_anteil`):** Von einer Lieferung Bio-ETBE sind 37 %
  befreit, von Bio-MTBE 22 %, von reinem Bioethanol alles.

**Annahme:** Das Modell prüft die Befreiungsgründe in der Reihenfolge des § 4 Abs 1 und gibt den ersten zutreffenden aus
(`befreiung`); trifft keiner zu, ist es `keine`, nicht „steuerpflichtig“ (der Gegenstand ist dann nach § 1 steuerbar, die
Steuer rechnet `Steuersaetze`). Die Entstehungstatbestände sind als Aufzählung `Tatbestand` modelliert; welcher
einschlägig ist, ist Eingabe. § 21 Abs 5 (Zerstörung oder Verlust) steht als Eingabe `zerstoertOderVerloren`.

## Nicht modelliert

* § 21 Abs 1 Z 2 bis 4 (Freischein, bestimmungswidrige Verwendung, Beschaffenheit des Freischeins) und Z 3a (Unregelmäßigkeit im
  Steueraussetzungsverfahren, § 38), § 21 Abs 6 Z 2, 3, 6 und 7, Abs 7 (Wegbringung), § 22 Abs 1 Z 2, 3, 7 und 8 (Schuldner in
  den Fällen Freischein, Unregelmäßigkeit, unrechtmäßiger Eingang, Herstellung ohne Bewilligung), § 23 (Anmeldung, Fälligkeit).
* Das Steueraussetzungsverfahren (§§ 25 bis 38): Steuerlager, Verkehr unter Steueraussetzung, registrierte Empfänger und
  Versender; die Einfuhr (§ 39), das Verbringen zu gewerblichen Zwecken (§§ 40 bis 42), der Versandhandel (§ 44) und die
  Steuererstattung bei Verbringen in andere Mitgliedstaaten (§ 46).
* § 4 Abs 1 Z 3, 4, 6, 8, 9, 11, 12 (amtliche Aufsicht, Untersuchung im Steuerlager, Herstellungsbetrieb, andere Zwecke, Abfallgas,
  Altöle) und Abs 2 (Verordnungen); § 5 Abs 1 Z 1, 2, 4 (Aufnahme in ein Steuerlager, andere Verwendung, versehentliche Vermischung),
  Abs 2 und 4; die Verfahren der Befreiung (Freischein, § 12).
* Die Nachversteuerung nach § 10 und § 24 (verbotswidrige Verwendung von gekennzeichnetem Gasöl): Das Gesetz nennt „den
  Unterschiedsbetrag zwischen der nicht ermäßigten und der nach § 3 Abs 1 Z 5 ermäßigten Mineralölsteuer“; das Modell rechnet ihn
  als Differenz der Sätze (`nachversteuerung`), aber nicht die Strafen (§ 11, Finanzstrafgesetz).
* Verwendung nach der Abgabe an der Tankstelle (kein zweites Mal Steuerschuld, § 21 Abs 1 Z 5 Halbsatz 2: im Modell `bereitsVersteuert`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.MinStG.Steuerschuld

open Steuersaetze

/-! ## Steuergegenstand (§ 1) -/

/-- Orte für die Frage, ob etwas im Steuergebiet liegt (§ 1 Abs 2). -/
inductive Ort where
  /-- Das Bundesgebiet, ohne Jungholz und Mittelberg. -/
  | bundesgebiet
  /-- Das Gebiet der Ortsgemeinde Jungholz (Tirol). -/
  | jungholz
  /-- Das Gebiet der Ortsgemeinde Mittelberg (Vorarlberg). -/
  | mittelberg
  /-- Außerhalb des Bundesgebiets. -/
  | ausland
  deriving DecidableEq, Repr

/-- § 1 Abs 2: Steuergebiet ist das Bundesgebiet, ausgenommen Jungholz und Mittelberg. -/
def imSteuergebiet : Ort → Bool
  | .bundesgebiet => true
  | _ => false

/-! ## Entstehung der Steuerschuld (§ 21) und Steuerschuldner (§ 22) -/

/-- Die Entstehungstatbestände des § 21, soweit das Modell sie kennt (siehe „Nicht modelliert“). -/
inductive Tatbestand where
  /-- § 21 Abs 1 Z 1: Wegbringung oder Entnahme aus einem Steuerlager (Entnahme in den freien Verkehr). -/
  | entnahmeSteuerlager
  /-- § 21 Abs 1 Z 5: Erstmalige Abgabe eines Kraftstoffs oder Heizstoffs zur Verwendung als Treibstoff oder zum Verheizen. -/
  | abgabeKraftOderHeizstoff
  /-- § 21 Abs 1 Z 6: Verwendung eines Kraftstoffs oder Heizstoffs als Treibstoff oder zum Verheizen, für den noch keine Steuerschuld
      entstanden ist. -/
  | verwendungKraftOderHeizstoff
  /-- § 21 Abs 1 Z 7: Einfuhr, ohne dass sich ein Steueraussetzungsverfahren anschließt. -/
  | einfuhr
  /-- § 21 Abs 2: Verwendung von Mineralöl als Treibstoff oder zum Verheizen, für das die Steuerschuld sonst nicht entstanden ist. -/
  | verwendungMineralOel
  /-- § 21 Abs 3: Herstellung von Mineralöl ohne Bewilligung. -/
  | herstellungOhneBewilligung
  deriving DecidableEq, Repr

/-- Der Zeitpunkt der Entstehung der Steuerschuld (§ 21 Abs 6). -/
inductive Zeitpunkt where
  /-- Z 1: Entnahme in den freien Verkehr. -/
  | entnahme
  /-- Z 4: Abgabe. -/
  | abgabe
  /-- Z 5: Überführung in den zoll- und steuerrechtlich freien Verkehr. -/
  | ueberfuehrung
  /-- Z 3 (Abs 2 und Z 6 Fälle): Verwendung. -/
  | verwendung
  /-- Z 7: Herstellung. -/
  | herstellung
  deriving DecidableEq, Repr

/-- § 21 Abs 6: der Zeitpunkt je Tatbestand. Für Z 6 und Abs 2 nennt Abs 6 Z 3 „Verwendung oder Abgabe“, hier `verwendung`. -/
def zeitpunkt : Tatbestand → Zeitpunkt
  | .entnahmeSteuerlager => .entnahme
  | .abgabeKraftOderHeizstoff => .abgabe
  | .verwendungKraftOderHeizstoff => .verwendung
  | .einfuhr => .ueberfuehrung
  | .verwendungMineralOel => .verwendung
  | .herstellungOhneBewilligung => .herstellung

/-- Die Umstände, die die Steuerschuld hindern (§ 21 Abs 1 Z 5 Halbsatz 2, Abs 5). -/
structure Umstaende where
  /-- § 21 Abs 1 Z 5 Halbsatz 2 und Z 6, Abs 2 („Ist für Mineralöle die Steuerschuld nicht ... entstanden“): Für den Kraftstoff,
      Heizstoff oder das Mineralöl ist die Steuerschuld schon entstanden (Verwendung nach der Abgabe oder Entnahme). -/
  bereitsVersteuert : Bool := false
  /-- § 21 Abs 5: Das Mineralöl ist vollständig zerstört oder unwiederbringlich verloren gegangen. -/
  zerstoertOderVerloren : Bool := false
  /-- Die Verwendung ist steuerfrei (Z 6, Abs 2 „es sei denn, diese Verwendung ist steuerfrei“). -/
  verwendungSteuerfrei : Bool := false
  deriving DecidableEq, Repr

/-- § 21: Entsteht die Steuerschuld? Nach Abs 5 nie bei Zerstörung oder Verlust; nach Abs 1 Z 5 und 6 nicht, wenn sie für den
    Kraftstoff oder Heizstoff schon entstanden ist; nach Z 6 und Abs 2 nicht bei steuerfreier Verwendung; nach Abs 2 auch nicht,
    wenn die Steuerschuld für das Mineralöl schon entstanden ist. -/
def entsteht (t : Tatbestand) (u : Umstaende) : Bool :=
  !u.zerstoertOderVerloren &&
    match t with
    | .entnahmeSteuerlager => true
    | .abgabeKraftOderHeizstoff => !u.bereitsVersteuert
    | .verwendungKraftOderHeizstoff => !u.bereitsVersteuert && !u.verwendungSteuerfrei
    | .einfuhr => true
    | .verwendungMineralOel => !u.bereitsVersteuert && !u.verwendungSteuerfrei
    | .herstellungOhneBewilligung => true

/-- Wer als Steuerschuldner in Betracht kommt (§ 22 Abs 1, soweit modelliert). -/
inductive Person where
  /-- § 22 Abs 1 Z 1: der Inhaber des Steuerlagers. -/
  | steuerlagerInhaber
  /-- § 22 Abs 1 Z 1 (unrechtmäßige Wegbringung oder Entnahme): die Person, die weggebracht oder entnommen hat, oder in
      deren Namen das geschah, sowie jeder Beteiligte. -/
  | wegbringerOderBeteiligter
  /-- § 22 Abs 1 Z 4: der Verwender (bei Z 6 und Abs 2). -/
  | verwender
  /-- § 22 Abs 1 Z 4: der Lieferer (bei Z 6 und Abs 2). -/
  | lieferer
  /-- § 22 Abs 1 Z 5: der Inhaber des Betriebes, in dem der Kraftstoff abgegeben wird (Geschäftsleitung im Steuergebiet). -/
  | betriebsinhaber
  /-- § 22 Abs 1 Z 5: die Person, auf deren Veranlassung die Abgabe erfolgt. -/
  | veranlasser
  /-- § 22 Abs 1 Z 6: die Person, die das Mineralöl anzumelden hat oder in deren Namen es angemeldet wird. -/
  | anmelder
  /-- § 22 Abs 1 Z 8: Hersteller, Beteiligte an der Herstellung und Personen, in deren Gewahrsame das Mineralöl ist. -/
  | hersteller
  deriving DecidableEq, Repr

/-- § 22 Abs 1: die Schuldner je Tatbestand. `unrechtmaessig` betrifft nur Z 1 („bei einer unrechtmäßigen Wegbringung oder
    Entnahme“ treten die Person, die wegbringt, und jeder Beteiligte hinzu). `betriebImSteuergebiet`: Bei Z 5 wird der
    Kraftstoff im Rahmen eines Betriebes abgegeben, dessen Geschäftsleitung sich im Steuergebiet befindet; sonst die Person,
    auf deren Veranlassung die Abgabe erfolgt, oder der Verwender. Mehrere Schuldner schulden gesamtschuldnerisch (Abs 2). -/
def schuldner (t : Tatbestand) (unrechtmaessig betriebImSteuergebiet : Bool) : List Person :=
  match t with
  | .entnahmeSteuerlager =>
      if unrechtmaessig then [.steuerlagerInhaber, .wegbringerOderBeteiligter] else [.steuerlagerInhaber]
  | .abgabeKraftOderHeizstoff =>
      if betriebImSteuergebiet then [.betriebsinhaber] else [.veranlasser, .verwender]
  | .verwendungKraftOderHeizstoff => [.verwender, .lieferer]
  | .einfuhr => [.anmelder]
  | .verwendungMineralOel => [.verwender, .lieferer]
  | .herstellungOhneBewilligung => [.hersteller]

/-! ## Befreiungen (§ 4) -/

/-- Die Befreiungsgründe des § 4 Abs 1, die das Modell kennt. -/
inductive Befreiungsgrund where
  /-- Z 1: Luftfahrtbetriebsstoff an Luftfahrtunternehmen aus Steuerlagern, unmittelbar für entgeltliche Luftfahrt-Dienstleistungen. -/
  | luftfahrt
  /-- Z 2: Schiffsbetriebsstoff an Schifffahrtunternehmen auf Donau, Bodensee, Neusiedlersee. -/
  | schifffahrt
  /-- Z 5 lit a: Heizzwecke und Dienstfahrzeuge diplomatischer oder konsularischer Vertretungen (Gegenseitigkeit). -/
  | diplomatisch
  /-- Z 7: Mineralöl ausschließlich aus biogenen Stoffen. -/
  | nurBiogen
  /-- Z 10: verflüssigtes Erdgas und verflüssigtes Biogas, die die Nachhaltigkeitskriterien erfüllen. -/
  | fluessigesErdgasNachhaltig
  deriving DecidableEq, Repr

/-- Die Angaben zu den Befreiungen. -/
structure Befreiungslage where
  /-- Z 1: Abgabe an ein Luftfahrtunternehmen aus einem Steuerlager oder Zolllager. -/
  luftfahrtAusSteuerlager : Bool := false
  /-- Z 1: Der Betriebsstoff dient unmittelbar der entgeltlichen Erbringung von Luftfahrt-Dienstleistungen. -/
  luftfahrtEntgeltlich : Bool := false
  /-- Abs 3 (für Z 1 und 2): Die Tätigkeit wird mit Gewinnerzielungsabsicht betrieben. -/
  gewinnerzielung : Bool := false
  /-- Abs 3 (für Z 1 und 2): Der Unternehmer handelt auf eigenes Risiko und eigene Verantwortung. -/
  eigenesRisiko : Bool := false
  /-- Z 2: Abgabe an ein Schifffahrtunternehmen für die gewerbsmäßige Beförderung auf Donau, Bodensee oder Neusiedlersee. -/
  schifffahrtGewerbsmaessig : Bool := false
  /-- Z 2: Bei Gasöl als Schiffsbetriebsstoff ist es gekennzeichnetes Gasöl (§ 9). Vorgabe `false` wie bei allen Befreiungsvoraussetzungen:
      Wer die Kennzeichnung nicht angibt, bekommt die Befreiung nicht. -/
  schiffGasoelGekennzeichnet : Bool := false
  /-- Z 2: Der Schiffsbetriebsstoff ist Gasöl. -/
  schiffBetriebsstoffIstGasoel : Bool := false
  /-- Z 5 lit a: Abgabe an eine diplomatische oder konsularische Vertretung für Heizzwecke oder Dienstfahrzeuge. -/
  diplomatischeVertretung : Bool := false
  /-- Z 5: Gegenseitigkeit gewährleistet. -/
  gegenseitigkeit : Bool := false
  /-- Z 7: Das Mineralöl besteht ausschließlich aus biogenen Stoffen. -/
  ausschliesslichBiogen : Bool := false
  /-- Z 10: verflüssigtes Erdgas oder Biogas mit erfüllten Nachhaltigkeitskriterien. -/
  verfluessigtNachhaltig : Bool := false
  deriving DecidableEq, Repr

/-- § 4 Abs 3: Gewerbsmäßigkeit. -/
def gewerbsmaessig (l : Befreiungslage) : Bool := l.gewinnerzielung && l.eigenesRisiko

/-- § 4 Abs 1 Z 1 und Abs 3: Luftfahrt-Befreiung. -/
def luftfahrtBefreit (l : Befreiungslage) : Bool :=
  l.luftfahrtAusSteuerlager && l.luftfahrtEntgeltlich && gewerbsmaessig l

/-- § 4 Abs 1 Z 2 und Abs 3: Schifffahrt-Befreiung; bei Gasöl nur mit gekennzeichnetem Gasöl. -/
def schifffahrtBefreit (l : Befreiungslage) : Bool :=
  l.schifffahrtGewerbsmaessig && gewerbsmaessig l && (!l.schiffBetriebsstoffIstGasoel || l.schiffGasoelGekennzeichnet)

/-- Der erste zutreffende Befreiungsgrund in der Reihenfolge des § 4 Abs 1 Z 1, 2, 5, 7, 10; `none`: keiner trifft zu. -/
def befreiung (l : Befreiungslage) : Option Befreiungsgrund :=
  if luftfahrtBefreit l then some .luftfahrt
  else if schifffahrtBefreit l then some .schifffahrt
  else if l.diplomatischeVertretung && l.gegenseitigkeit then some .diplomatisch
  else if l.ausschliesslichBiogen then some .nurBiogen
  else if l.verfluessigtNachhaltig then some .fluessigesErdgasNachhaltig
  else none

/-- § 4 Abs 1 Z 7: befreiter Anteil in Prozent: Bio-ETBE 37 %, Bio-MTBE 22 %, alle anderen biogenen Stoffe 100 %. -/
def biogenBefreiterAnteil : Bool → Bool → Nat
  | true, _ => 37
  | false, true => 22
  | false, false => 100

/-! ## Verbringen zu privaten Zwecken (§ 43) -/

/-- Das Behältnis, in dem Treibstoff befördert wird (§ 43 Abs 1 Satz 2 Z 2). -/
inductive Behaelter where
  /-- Der Hauptbehälter des Fahrzeugs. -/
  | hauptbehaelter
  /-- Der Reservebehälter. -/
  | reservebehaelter
  /-- Ein anderes Behältnis. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 43 Abs 1: Mineralöl, das eine natürliche Person im steuerrechtlich freien Verkehr eines anderen Mitgliedstaats für den
    eigenen Bedarf erwirbt und selbst ins Steuergebiet verbringt, ist steuerfrei, wenn es privat verwendet wird; ausgeschlossen
    sind Heizöle und Treibstoffe in anderen Behältnissen als Haupt- oder Reservebehälter. -/
def privatSteuerfrei (privat heizoel : Bool) (b : Behaelter) : Bool :=
  privat && !heizoel && decide (b ≠ .anderes)

/-! ## Erstattung und Vergütung (§ 5) -/

/-- § 5 Abs 6 Satz 2: Der Antrag ist bei sonstigem Verlust des Anspruchs bis zum Ablauf des auf die Verwendung folgenden
    Kalenderjahres zu stellen. `antragJahr`: Kalenderjahr der Antragstellung. -/
def antragRechtzeitig (verwendungJahr antragJahr : Nat) : Bool := decide (antragJahr ≤ verwendungJahr + 1)

/-- § 5 Abs 1 Z 3: Wurde die Steuer nach einem höheren Satz entrichtet, als für die tatsächliche Verwendung vorgesehen ist, wird nur
    die Steuerdifferenz erstattet oder vergütet (Cent je Menge). Ist der entrichtete Satz nicht höher, nichts. Die Differenz wird
    aus dem Satzunterschied gerechnet und abgerundet (nicht als Unterschied zweier schon abgerundeter Steuerbeträge, der um einen
    Cent zu hoch ausfallen kann); Rundung wie bei `steuerCent`. -/
def steuerdifferenzCent (entrichtet vorgesehen : Satz) (menge : Nat) : Nat :=
  menge * (entrichtet.euroJe1000 - vorgesehen.euroJe1000) / 10

/-- § 10 Abs 1 Satz 1 (Nachversteuerung bei verbotswidriger Verwendung von gekennzeichnetem Gasöl): Unterschiedsbetrag zwischen der
    nicht ermäßigten Steuer (Z 4 lit b: 425 Euro je 1 000 l) und der ermäßigten nach Z 5 (hier der Satz der Z 5 lit b, 128 Euro, bzw.
    lit a, 98 Euro). `begünstigt`: Die Beschaffenheit des gekennzeichneten Gasöls erfüllt Z 5 lit a. -/
def nachversteuerung (b : Beschaffenheit) (liter : Nat) : Nat :=
  steuerdifferenzCent (grundsatz .gasoel .treibstoff ungeeignet) (grundsatz .gekennzeichnetesGasoel .verheizen b) liter

/-! ## Beispiele (jeder Ausgang) -/

/-- Steuergebiet: nur das Bundesgebiet ohne Jungholz und Mittelberg. -/
example : imSteuergebiet .bundesgebiet = true ∧ imSteuergebiet .jungholz = false ∧
    imSteuergebiet .mittelberg = false ∧ imSteuergebiet .ausland = false := by decide

/-- Entstehung: bei Entnahme aus dem Steuerlager ja; bei Verlust nein; die Verwendung eines schon versteuerten Kraftstoffs nein;
    die steuerfreie Verwendung nein; die Verwendung von Mineralöl nach Abs 2 nur, wenn die Steuerschuld noch nicht entstanden ist. -/
example :
    entsteht .entnahmeSteuerlager {} = true ∧
    entsteht .entnahmeSteuerlager { zerstoertOderVerloren := true } = false ∧
    entsteht .verwendungKraftOderHeizstoff { bereitsVersteuert := true } = false ∧
    entsteht .verwendungMineralOel { verwendungSteuerfrei := true } = false ∧
    entsteht .verwendungMineralOel { bereitsVersteuert := true } = false ∧
    entsteht .verwendungMineralOel {} = true ∧
    entsteht .abgabeKraftOderHeizstoff {} = true ∧ entsteht .einfuhr {} = true := by decide

/-- Schuldner: bei Entnahme der Steuerlagerinhaber (bei unrechtmäßiger zusätzlich der Wegbringer), bei Abgabe im Betrieb der
    Betriebsinhaber, sonst Veranlasser oder Verwender. -/
example :
    schuldner .entnahmeSteuerlager false false = [.steuerlagerInhaber] ∧
    schuldner .entnahmeSteuerlager true false = [.steuerlagerInhaber, .wegbringerOderBeteiligter] ∧
    schuldner .abgabeKraftOderHeizstoff false true = [.betriebsinhaber] ∧
    schuldner .abgabeKraftOderHeizstoff false false = [.veranlasser, .verwender] ∧
    schuldner .einfuhr false false = [.anmelder] := by decide

/-- Befreiungen: jeder Ausgang. Das Luftfahrtunternehmen mit Gewinnerzielung, eigenem Risiko, entgeltlicher Dienstleistung und Abgabe
    aus dem Steuerlager ist befreit; fehlt die Gewinnerzielungsabsicht oder die Abgabe aus dem Steuerlager, nicht; die Schifffahrt
    mit Gasöl nur mit gekennzeichnetem Gasöl; Diplomaten nur bei Gegenseitigkeit; reiner Biokraftstoff; Flüssigerdgas mit
    Nachhaltigkeitsnachweis; sonst `none`. -/
example :
    befreiung { luftfahrtAusSteuerlager := true, luftfahrtEntgeltlich := true, gewinnerzielung := true, eigenesRisiko := true }
      = some .luftfahrt ∧
    befreiung { luftfahrtAusSteuerlager := true, luftfahrtEntgeltlich := true, gewinnerzielung := false, eigenesRisiko := true }
      = none ∧
    befreiung { luftfahrtAusSteuerlager := false, luftfahrtEntgeltlich := true, gewinnerzielung := true, eigenesRisiko := true }
      = none ∧
    befreiung { schifffahrtGewerbsmaessig := true, gewinnerzielung := true, eigenesRisiko := true,
                schiffBetriebsstoffIstGasoel := true, schiffGasoelGekennzeichnet := true } = some .schifffahrt ∧
    befreiung { schifffahrtGewerbsmaessig := true, gewinnerzielung := true, eigenesRisiko := true,
                schiffBetriebsstoffIstGasoel := true, schiffGasoelGekennzeichnet := false } = none ∧
    befreiung { schifffahrtGewerbsmaessig := true, gewinnerzielung := true, eigenesRisiko := true,
                schiffBetriebsstoffIstGasoel := true } = none ∧
    befreiung { schifffahrtGewerbsmaessig := true, gewinnerzielung := true, eigenesRisiko := true,
                schiffBetriebsstoffIstGasoel := false } = some .schifffahrt ∧
    befreiung { diplomatischeVertretung := true, gegenseitigkeit := true } = some .diplomatisch ∧
    befreiung { diplomatischeVertretung := true, gegenseitigkeit := false } = none ∧
    befreiung { ausschliesslichBiogen := true } = some .nurBiogen ∧
    befreiung { verfluessigtNachhaltig := true } = some .fluessigesErdgasNachhaltig := by decide

/-- Bio-Anteile: Bio-ETBE 37 %, Bio-MTBE 22 %, anderes voll. -/
example : biogenBefreiterAnteil true false = 37 ∧ biogenBefreiterAnteil false true = 22 ∧
    biogenBefreiterAnteil false false = 100 := by decide

/-- Privat aus dem Ausland: Hauptbehälter und Reservebehälter steuerfrei, anderes Behältnis nicht, Heizöl nie, gewerblich nie. -/
example :
    privatSteuerfrei true false .hauptbehaelter = true ∧ privatSteuerfrei true false .reservebehaelter = true ∧
    privatSteuerfrei true false .anderes = false ∧ privatSteuerfrei true true .hauptbehaelter = false ∧
    privatSteuerfrei false false .hauptbehaelter = false := by decide

/-- Fristen: Verwendung 2025, Antrag bis Ende 2026 rechtzeitig, 2027 nicht mehr. -/
example : antragRechtzeitig 2025 2026 = true ∧ antragRechtzeitig 2025 2027 = false ∧
    antragRechtzeitig 2025 2025 = true := by decide

/-- Nachversteuerung: Für 1 000 l gekennzeichnetes Gasöl (mit Schwefelgehalt bis 10 mg/kg, Z 5 lit a, 98 Euro) ist der
    Unterschiedsbetrag zur nicht ermäßigten Steuer von Gasöl (425 Euro je 1 000 l) 327 Euro (32 700 Cent). -/
example : nachversteuerung ausreichend 1000 = 32700 := by decide

/-! ## Sätze -/

/-- Befund: Bei Entnahme aus dem Steuerlager nach § 21 Abs 1 Z 1 ohne Unrechtmäßigkeit schuldet nur der Steuerlagerinhaber: kein
    Verwender, kein Lieferer, kein Betriebsinhaber. (VwGH Ro 2023/16/0006, `ECLI:AT:VWGH:2025:RO2023160006.J02`, zu § 22 Abs 1 Z 1.) -/
theorem entnahme_schuldner_nur_steuerlagerinhaber (b : Bool) :
    schuldner .entnahmeSteuerlager false b = [.steuerlagerInhaber] := by
  simp [schuldner]

/-- Befund: Der Verwender, der Tankkunde, schuldet bei einer rechtmäßigen Entnahme aus dem Steuerlager nie. -/
theorem tankkunde_nicht_schuldner_bei_entnahme (b : Bool) :
    Person.verwender ∉ schuldner .entnahmeSteuerlager false b := by
  simp [schuldner]

/-- Befund: Bei Kraftstoffen schuldet der Verwender bei der Abgabe nur dann, wenn sie nicht im Rahmen eines Betriebes mit
    Geschäftsleitung im Steuergebiet erfolgt; erfolgt sie dort, schuldet er nicht (§ 22 Abs 1 Z 5). -/
theorem privater_verwender_schuldet_nur_ohne_betrieb (b : Bool) :
    Person.verwender ∈ schuldner .abgabeKraftOderHeizstoff false b ↔ b = false := by
  cases b <;> simp [schuldner]

/-- Befund: Die Steuerschuld entsteht bei Zerstörung oder Verlust des Mineralöls in keinem Tatbestand (§ 21 Abs 5). -/
theorem zerstoert_keine_steuerschuld (t : Tatbestand) (u : Umstaende) (h : u.zerstoertOderVerloren = true) :
    entsteht t u = false := by
  simp [entsteht, h]

/-- Befund: Wer Mineralöl rechtmäßig aus einem Steuerlager entnimmt, löst die Steuerschuld im Zeitpunkt der Entnahme aus; der
    Zeitpunkt ist `entnahme`, nicht die Abgabe an der Zapfsäule (§ 21 Abs 6 Z 1). (Ausgewiesen: Das Theorem faltet die Tabelle
    `zeitpunkt` auf; die Aussage steht in ihr.) -/
theorem zeitpunkt_entnahme : zeitpunkt .entnahmeSteuerlager = .entnahme ∧ zeitpunkt .abgabeKraftOderHeizstoff = .abgabe := by
  decide

/-- Befund: Die Luftfahrt-Befreiung verlangt die Abgabe aus einem Steuerlager oder Zolllager: Ohne sie ist das Luftfahrtunternehmen
    nicht nach Z 1 befreit, auch bei Gewinnerzielung und entgeltlicher Dienstleistung (VwGH Ro 2023/16/0006, `.J02`: die Abgabe
    aus dem Steuer- oder Zolllager ist Voraussetzung). -/
theorem befreiung_luftfahrt_nur_aus_steuerlager (l : Befreiungslage) (h : l.luftfahrtAusSteuerlager = false) :
    luftfahrtBefreit l = false := by
  simp [luftfahrtBefreit, h]

/-- Befund: Ohne Gewinnerzielungsabsicht gibt es keine Befreiung nach Z 1 oder Z 2 (Abs 3). Ein Hobbyflug ist nicht befreit. -/
theorem kein_gewinn_keine_befreiung (l : Befreiungslage) (h : l.gewinnerzielung = false) :
    luftfahrtBefreit l = false ∧ schifffahrtBefreit l = false := by
  simp [luftfahrtBefreit, schifffahrtBefreit, gewerbsmaessig, h]

/-- Befund: Der befreite Anteil von Bio-ETBE (37 %) und Bio-MTBE (22 %) liegt unter 100 %, von anderen biogenen Stoffen bei 100 %. -/
theorem biogen_befreiter_anteil :
    biogenBefreiterAnteil true false = 37 ∧ biogenBefreiterAnteil false true = 22 ∧ biogenBefreiterAnteil false false = 100 := by
  decide

/-- Befund: Privat aus dem Ausland steuerfrei (Haupt- oder Reservebehälter) und nicht steuerfrei (anderes Behältnis) kommen beide vor
    (Beispiel mit denselben übrigen Angaben). -/
theorem privat_hauptbehaelter_frei : privatSteuerfrei true false .hauptbehaelter = true := by decide

/-- Befund: Im Kanister (anderes Behältnis) nie steuerfrei, gleich wie die übrigen Angaben. -/
theorem privat_kanister_nicht_frei (privat heizoel : Bool) : privatSteuerfrei privat heizoel .anderes = false := by
  simp [privatSteuerfrei]

/-- Befund: Die Steuerdifferenz nach § 5 Abs 1 Z 3 ist nie größer als die entrichtete Steuer und null, wenn der vorgesehene Satz
    nicht niedriger ist als der entrichtete. (Ausgewiesen: folgt aus der Definition `steuerdifferenzCent`; der Anspruch steht in
    ihrer Form, der Satz zeigt nur die Grenzen.) -/
theorem steuerdifferenz_hoechstens_entrichtet (e v : Satz) (m : Nat) :
    steuerdifferenzCent e v m ≤ steuerCent e m ∧ (e.euroJe1000 ≤ v.euroJe1000 → steuerdifferenzCent e v m = 0) := by
  unfold steuerdifferenzCent steuerCent
  constructor
  · exact Nat.div_le_div_right (Nat.mul_le_mul_left _ (Nat.sub_le _ _))
  · intro h
    have : e.euroJe1000 - v.euroJe1000 = 0 := by omega
    simp [this]

/-- Die Nachversteuerung ist bei Schwefelgehalt bis 10 mg/kg (Z 5 lit a) um 30 Euro je 1 000 l höher als bei Z 5 lit b
    (128 Euro): 327 gegenüber 297 Euro je 1 000 l. -/
example : nachversteuerung ausreichend 1000 = 32700 ∧ nachversteuerung ungeeignet 1000 = 29700 := by decide

end AustrianLawLean.MinStG.Steuerschuld
