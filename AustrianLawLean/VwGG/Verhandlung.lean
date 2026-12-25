import AustrianLawLean.VwGG.Einstellung
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Verhandlung und Prüfungsumfang beim Verwaltungsgerichtshof (§§ 39 bis 41 VwGG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, VwGG (Gesetzesnummer `10000795`): § 39 (`NOR40228873`), § 40 (`NOR40228874`), § 41 (`NOR40148138`).

Zitate:
* **§ 39 VwGG:**
  * § 39 Abs 1 Satz 1: „Über die Revision ist nach Abschluss des Vorverfahrens eine Verhandlung vor dem Verwaltungsgerichtshof durchzuführen, wenn“
  * § 39 Abs 1 Z 1 Satz 1: „der Revisionswerber innerhalb der Revisionsfrist oder eine andere Partei innerhalb der Frist zur Erstattung der Revisionsbeantwortung die Durchführung der Verhandlung beantragt hat.“
  * § 39 Abs 1 Z 1 Satz 2: „Ein solcher Antrag kann nur mit Zustimmung der anderen Parteien zurückgezogen werden;“
  * § 39 Abs 1 Z 2: „der Berichter oder der Vorsitzende die Durchführung der Verhandlung für zweckmäßig erachtet oder der Senat sie beschließt.“
  * § 39 Abs 2 Satz 1: „Der Verwaltungsgerichtshof kann ungeachtet eines Parteiantrages nach Abs. 1 Z 1 von einer Verhandlung absehen, wenn“
  * § 39 Abs 2 Z 1: „das Verfahren einzustellen (§ 33) oder die Revision zurückzuweisen ist (§ 34);“
  * § 39 Abs 2 Z 1a: „die Revision ohne weiteres Verfahren als unbegründet abzuweisen (§ 35 Abs. 1) oder das angefochtene Erkenntnis oder der angefochtene Beschluss ohne weiteres Verfahren aufzuheben ist (§ 35 Abs. 2);“
  * § 39 Abs 2 Z 2: „das angefochtene Erkenntnis oder der angefochtene Beschluss wegen Rechtswidrigkeit infolge Unzuständigkeit des Verwaltungsgerichtes aufzuheben ist (§ 42 Abs. 2 Z 2);“
  * § 39 Abs 2 Z 3: „das angefochtene Erkenntnis oder der angefochtene Beschluss wegen Rechtswidrigkeit infolge Verletzung von Verfahrensvorschriften aufzuheben ist (§ 42 Abs. 2 Z 3);“
  * § 39 Abs 2 Z 4: „das angefochtene Erkenntnis oder der angefochtene Beschluss nach der ständigen Rechtsprechung des Verwaltungsgerichtshofes wegen Rechtswidrigkeit seines Inhalts aufzuheben ist;“
  * § 39 Abs 2 Z 5: „keine andere Partei eine Revisionsbeantwortung eingebracht hat und das angefochtene Erkenntnis oder der angefochtene Beschluss aufzuheben ist;“
  * § 39 Abs 2 Z 6: „die Schriftsätze der Parteien und die Akten des Verfahrens vor dem Verwaltungsgericht erkennen lassen, dass die mündliche Erörterung eine weitere Klärung der Rechtssache nicht erwarten lässt und einem Entfall der Verhandlung weder Art. 6 Abs. 1 der Konvention zum Schutze der Menschenrechte und Grundfreiheiten, BGBl. Nr. 210/1958, noch Art. 47 der Charta der Grundrechte der Europäischen Union, ABl. Nr. C 83 vom 30.03.2010 S. 389 entgegenstehen.“
  * § 39 Abs 3: „Hat eine Verhandlung vor dem Fünfersenat stattgefunden, so ist sie vor dem verstärkten Senat (§ 13) nur dann zu wiederholen, wenn der verstärkte Senat dies beschließt.“
* **§ 40 VwGG:**
  * § 40 Abs 1: „Die Verhandlung ordnet der Vorsitzende an.“
  * § 40 Abs 2 Satz 1: „Zur Verhandlung sind alle Parteien zu laden.“
  * § 40 Abs 2 Satz 2: „Das Ausbleiben von Parteien steht jedoch der Verhandlung und Entscheidung nicht entgegen.“
  * § 40 Abs 3: „Die Verhandlung findet vor dem Senat statt.“
  * § 40 Abs 4 Satz 1: „Die Verhandlung ist öffentlich.“
  * § 40 Abs 4 Satz 2: „Die Öffentlichkeit darf von der Verhandlung nur so weit ausgeschlossen werden, als dies aus Gründen der Sittlichkeit, der öffentlichen Ordnung oder der nationalen Sicherheit, der Wahrung von Geschäfts- und Betriebsgeheimnissen sowie im Interesse des Schutzes Jugendlicher oder des Privatlebens einer Partei, eines Opfers, eines Zeugen oder eines Dritten geboten ist.“
  * § 40 Abs 4a: „Der Ausschluss der Öffentlichkeit erfolgt durch Beschluss des Senates entweder von Amts wegen oder auf Antrag einer Partei oder eines Zeugen.“
  * § 40 Abs 4b: „Unmittelbar nach der Verkündung des Beschlusses über den Ausschluss der Öffentlichkeit haben sich alle Zuhörer zu entfernen, doch können die Parteien verlangen, dass je drei Personen ihres Vertrauens die Teilnahme an der Verhandlung gestattet wird.“
  * § 40 Abs 4c: „Wenn die Öffentlichkeit von einer Verhandlung ausgeschlossen wurde, ist es so weit untersagt, daraus Umstände weiterzuverbreiten, als dies aus den in Abs. 4 angeführten Gründen geboten ist.“
  * § 40 Abs 5 Satz 1: „Der Vorsitzende eröffnet, leitet und schließt die Verhandlung und handhabt die Sitzungspolizei.“
  * § 40 Abs 5 Satz 2: „Die Verhandlung beginnt mit dem Vortrag des Berichters.“
  * § 40 Abs 5 Satz 3: „Der Vorsitzende hat von Amts wegen für die vollständige Erörterung der Rechtssache zu sorgen.“
  * § 40 Abs 5 Satz 4: „Auch die sonstigen Mitglieder des Senates sind befugt, Fragen zu stellen.“
  * § 40 Abs 6: „Über Einwendungen gegen Anordnungen, die das Verfahren betreffen, sowie über Anträge, die im Laufe des Verfahrens gestellt werden, ist durch Beschluss zu entscheiden.“
  * § 40 Abs 6a Satz 1: „Die Verhandlung kann mit Einverständnis der Parteien nach Maßgabe der technischen Möglichkeiten unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung durchgeführt werden, es sei denn, das persönliche Erscheinen vor dem Verwaltungsgerichtshof ist unter Berücksichtigung der Verfahrensökonomie zweckmäßiger oder aus besonderen Gründen erforderlich.“
  * § 40 Abs 6a Satz 2: „Die näheren Regelungen werden in der Geschäftsordnung (§ 19) getroffen.“
  * § 40 Abs 6a Satz 3: „Das Einverständnis gilt als erteilt, soweit die Parteien nicht innerhalb einer vom Verwaltungsgerichtshof festgesetzten angemessenen Frist widersprechen.“
  * § 40 Abs 7 Satz 1: „Über jede Verhandlung ist eine Niederschrift anzufertigen.“
  * § 40 Abs 7 Satz 2: „Diese hat die Namen der Mitglieder des Senates, des Schriftführers, der Parteien und ihrer Vertreter sowie die wesentlichen Vorkommnisse der Verhandlung, insbesondere Anträge der Parteien, zu enthalten und ist vom Vorsitzenden und vom Schriftführer zu unterfertigen.“
  * § 40 Abs 8: „Eine Verhandlung darf nur aus erheblichen Gründen vertagt werden; im Zuge einer Verhandlung beschließt die Vertagung der Senat, sonst verfügt sie der Vorsitzende.“
* **§ 41 VwGG:**
  * § 41 Satz 1: „Soweit nicht Rechtswidrigkeit infolge Unzuständigkeit des Verwaltungsgerichtes oder infolge Verletzung von Verfahrensvorschriften vorliegt (§ 42 Abs. 2 Z 2 und 3), hat der Verwaltungsgerichtshof das angefochtene Erkenntnis oder den angefochtenen Beschluss auf Grund des vom Verwaltungsgericht angenommenen Sachverhalts im Rahmen der geltend gemachten Revisionspunkte (§ 28 Abs. 1 Z 4) bzw. der Erklärung über den Umfang der Anfechtung (§ 28 Abs. 2) zu überprüfen.“
  * § 41 Satz 2: „Ist er der Ansicht, dass für die Entscheidung über die Rechtswidrigkeit des Erkenntnisses oder Beschlusses in einem der Revisionspunkte oder im Rahmen der Erklärung über den Umfang der Anfechtung Gründe maßgebend sein könnten, die einer Partei bisher nicht bekannt gegeben wurden, so hat er die Parteien darüber zu hören und erforderlichenfalls eine Vertagung anzuordnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 39 (4 Treffer), § 40 (0 Treffer), § 41 (1 Treffer); 0 Treffer heißt nur, dass unter der Norm „VwGG §40“ im RIS (Justiz) nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH (hier fehlt die wichtigere Rechtsprechung zum Absehen von der Verhandlung). Die Rechtssätze zu § 39 sind Entscheidungen des Europäischen Gerichtshofs für Menschenrechte (im RIS Justiz als „AUSL“ geführt) und beziehen sich auf frühere Fassungen des § 39 Abs 2:
* § 39, EGMR (im RIS Justiz) **RS0121317** (`ECLI:AT:AUSL000:2003:RS0121317`, Bsw43454/98; 2003-04-10): »Art 6 MRK ist anwendbar auf ein Verfahren über die Bewilligung der freiberuflichen Ausübung eines Berufs (hier: Physiotherapeut). Es besteht daher Anspruch auf eine mündliche Verhandlung, wenn der Bsf dies beantragt hat und nichts darauf hindeutet, dass der Gegenstand des Verfahrens seiner Art nach besser in einem schriftlichen Verfahren abgehandelt werden könnte. Bakker gegen Österreich.« Gelesen: Art 6 EMRK gibt Anspruch auf eine mündliche Verhandlung, wenn sie beantragt wurde und nichts darauf hindeutet, dass der Gegenstand besser schriftlich abgehandelt werden könnte. Das ist die Grenze, die § 39 Abs 2 Z 6 heute im Wortlaut zieht (Konventionsmaßstab neben der Frage, ob die Erörterung etwas klärt); das Modell führt beides als Wertungen (`absehenMoeglich`).
* § 39, EGMR (im RIS Justiz) **RS0120986** (`ECLI:AT:AUSL000:1997:RS0120986`, Bsw14696/89; 1997-04-23): »Der österreichische Vorbehalt zu Art 6 Abs 1 MRK ist auf § 39 Abs 2 Z 6 VwGG nicht anwendbar.« Gelesen: Der österreichische Vorbehalt zu Art 6 Abs 1 EMRK greift bei § 39 Abs 2 Z 6 nicht. Damit steht die Konventionsgrenze nicht zur Disposition des Vorbehalts; heute nennt Z 6 Art 6 EMRK und Art 47 GRC ausdrücklich als Grenze.
* § 39, EGMR (im RIS Justiz) **RS0120985** (`ECLI:AT:AUSL000:1997:RS0120985`, Bsw14696/89; Bsw22811/93; 1999-11-30): »Die Verweigerung einer mündlichen Verhandlung vor dem österreichischen VwGH in einem Zusammenlegungsverfahren verletzt das Recht auf eine mündliche Verhandlung.« Gelesen: Die Verweigerung der mündlichen Verhandlung in einem Zusammenlegungsverfahren verletzte das Recht auf mündliche Verhandlung. Ein Anwendungsfall derselben Grenze, nicht als eigener Satz modelliert.
* § 41, OGH **RS0082048** (`ECLI:AT:OGH0002:1995:RS0082048`, 1Ob7/95; 1995-05-29): »Die Bindung des VwGH an die Sachverhaltsannahme der Behörde besteht jedoch nur insoweit, als die Behörde den Sachverhalt in einem von wesentlichen Mängeln freien Verfahren feststellte. Auch behauptete Aktenwidrigkeiten gehören zu jenen Beschwerdepunkten, die einer inhaltlichen Nachprüfung durch den VwGH unterliegen.« Gelesen (OGH, zu einem Bescheid nach altem Recht): Die Bindung an den Sachverhalt besteht nur, wenn er in einem von wesentlichen Mängeln freien Verfahren festgestellt wurde; behauptete Aktenwidrigkeiten sind inhaltlich zu überprüfen. Das passt zum Vorbehalt in § 41 Satz 1 (Verfahrensvorschriften, § 42 Abs 2 Z 3); im Modell ist der Verfahrensmangel Eingang von `bindungAnSachverhalt`.
Gelesen und nicht übernommen: RS0120814 (§ 39: Vorbehalt zu Art 6 EMRK beim Agrarverfahrensgesetz, nicht beim VwGG).

## Spannungen

**Wortlautfragen, nicht entschieden:**
* **Antragsrecht und Zeitpunkt (§ 39 Abs 1 Z 1):** „Der Revisionswerber innerhalb der Revisionsfrist oder eine andere Partei innerhalb der Frist zur Erstattung der Revisionsbeantwortung“: Für eine Partei, der keine Frist zur Revisionsbeantwortung gesetzt wurde, nennt der Text keine Grenze (`antragZeitgerecht` nimmt ihr Fristende als Eingang).
* **Ermessen und Verpflichtung (§ 39 Abs 2):** Der Verwaltungsgerichtshof „kann“ von der Verhandlung absehen; das Modell rechnet nur, ob einer der Gründe vorliegt (`absehenMoeglich`), nicht, ob er davon Gebrauch macht.
* **Z 5 ohne Beantwortung (§ 39 Abs 2 Z 5):** Die Bedingung, dass keine andere Partei eine Revisionsbeantwortung eingebracht hat und aufzuheben ist: Ob auch eine Aufhebung nach Z 2, 3 oder 4 gemeint ist (dort auch ohne Z 5 möglich), ist für das Ergebnis gleichgültig, weil die Gründe sich nur als „oder“ verbinden.
* **Teilnahme bei Ausschluss (§ 40 Abs 4b):** Wer ein Verlangen auf Teilnahme dreier Vertrauenspersonen stellen kann, sagt der Satz mit „die Parteien“; `anspruchAufVertrauenspersonen` rechnet je Partei.
* **Einverständnis nach Fristablauf (§ 40 Abs 6a Satz 3):** „Das Einverständnis gilt als erteilt, soweit die Parteien nicht innerhalb einer vom Verwaltungsgerichtshof festgesetzten angemessenen Frist widersprechen“; ob ein verspäteter Widerspruch es beseitigt, sagt der Text nicht, das Modell liest: nein (`einverstaendnisGilt_grenzen`).

## Befunde

* **Verhandlung auf Antrag oder von Amts wegen (`verhandlungspflicht_faelle`):** Nach Abschluss des Vorverfahrens ist zu verhandeln, wenn ein zeitgerechter, nicht wirksam zurückgezogener Antrag vorliegt oder der Berichter oder Vorsitzende sie für zweckmäßig erachtet oder der Senat sie beschließt; ein feststehender Grund schlägt eine offene Wertung. Läuft das Vorverfahren noch, ist die Pflicht noch nicht fällig. Ein Antrag allein verpflichtet nur vorbehaltlich des § 39 Abs 2: Liegt ein Grund zum Absehen vor, entfällt die Pflicht ungeachtet des Antrags (`verhandlungspflichtNachAbs2_faelle`).
* **Zeitgrenze des Antrags (`antragZeitgerecht_grenzen`):** Am Endtag der Revisionsfrist (Revisionswerber) bzw. der Beantwortungsfrist (andere Partei) noch zeitgerecht, am Tag danach nicht.
* **Zurückziehung (`zurueckziehungErlaubt_grenzen`):** Nur, wenn alle anderen Parteien zustimmen.
* **Absehen von der Verhandlung (`absehenMoeglich_faelle`, `absehenMoeglich_feststehend_schlaegt_offen`):** Die Gründe der Z 1 bis Z 4 hängen an der Art der Erledigung, Z 5 an Aufhebung ohne Beantwortung, Z 6 an der Wertung, dass die Erörterung nichts klärt und die Konvention nicht entgegensteht; eine feststehende Erledigungsart schlägt die offenen Wertungen der Z 6.
* **Wiederholung vor dem verstärkten Senat (`wiederholung_faelle`):** Nur wenn zuvor vor dem Fünfersenat verhandelt wurde, und dann nur auf Beschluss des verstärkten Senats; sonst nicht geregelt (`none`).
* **Ausbleiben (`verhandlungDurchfuehrbar_faelle`):** Das Ausbleiben von Parteien steht der Verhandlung nicht entgegen, wenn ordnungsgemäß geladen wurde; ohne Ladung sagt Abs 2 nichts (`none`).
* **Ausschluss der Öffentlichkeit (`ausschlussZulaessig_faelle`):** Nur aus den aufgezählten Gründen und nur, soweit geboten (Wertung); jeder andere Grund ist ausgeschlossen. Das Verbreitungsverbot greift nur nach einem Ausschluss; ohne Ausschluss ordnet Abs 4c nichts an (`none`, `verbreitungsverbot_faelle`).
* **Vertrauenspersonen (`anspruchAufVertrauenspersonen_grenzen`):** Je Partei bis zu drei.
* **Technische Verhandlung (`videoverhandlungMoeglich_faelle`, `einverstaendnisGilt_grenzen`):** Nur mit Einverständnis und technischer Möglichkeit, außer das persönliche Erscheinen ist zweckmäßiger oder erforderlich; das Einverständnis gilt als erteilt, wenn nicht binnen der Frist widersprochen wird.
* **Niederschrift (`niederschriftVollstaendig_faelle`):** Alle sechs Bestandteile; fehlt einer, ist sie unvollständig.
* **Vertagung (`vertagung_faelle`):** Im Zuge der Verhandlung beschließt sie der Senat, sonst verfügt sie der Vorsitzende; zulässig nur aus erheblichen Gründen (Wertung).
* **Anhörung und Vertagung (`anhoerungNoetig_faelle`, `vertagungNachAnhoerung_faelle`):** Ist die Anhörung nötig, ist erforderlichenfalls zu vertagen; ohne nötige Anhörung keine Vertagung.
* **Prüfungsumfang (`bindungAnSachverhalt_faelle`, `anhoerungNoetig_faelle`):** Der Verwaltungsgerichtshof prüft auf Grund des vom Verwaltungsgericht angenommenen Sachverhalts, außer bei Unzuständigkeit oder Verfahrensvorschriftenverletzung (dann ordnet § 41 nichts an, siehe § 42 Abs 2 Z 2 und 3); Parteien sind zu hören, wenn ihnen maßgebende Gründe bisher nicht bekannt gegeben wurden.

**Annahmen:**
* Die Revisionsfrist und die Beantwortungsfrist sind Eingaben (Tageszahlen); die Rechnung folgt `AustrianLawLean.AVG.Fristen`.
* Die Art der Erledigung (§ 39 Abs 2) ist die vom Gericht beabsichtigte, nicht das Ergebnis einer Prüfung; „nach der ständigen Rechtsprechung“ (Z 4) ist durch die Wahl der Erledigungsart `aufhebungStaendigeRechtsprechung` bestimmt.
* Die Organisationsnormen des § 40 (Anordnung, Ladung, Senat, Leitung, Sitzungspolizei, Beschlüsse über Anträge) sind nicht als Prüfung, sondern nur zitiert.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 91 Mutanten, 85 gültig, 82 getötet, 3 überlebt, 6 ungültig (Fehler in einer Definition).
* Überlebt: drei Vertauschungen von Argumenten bei `Wertung.und` oder `Wertung.oder` (äquivalent, die Verknüpfungen sind kommutativ).
* Sätze ohne brechenden Mutanten: `imRahmenDerRevisionspunkte_faelle` (`imRahmenDerRevisionspunkte` gibt die Rechnung von `AustrianLawLean.VwGG.Einstellung.pruefungsgegenstand` weiter und hat keinen gültigen Mutanten; ein handgemachter Mutant mit leerer Liste bricht den Satz).

## Nicht modelliert

* @nicht-modelliert p39/abs1/satz1: Einleitungssatz der Fälle (durch die Z 1 und Z 2 in `verhandlungspflicht` abgebildet)
* @nicht-modelliert p39/abs2/satz1: Einleitungssatz der Fälle des Absehens (durch die Z 1 bis Z 6 in `absehenMoeglich` abgebildet)
* @nicht-modelliert p40/abs1: Organisationsnorm (der Vorsitzende ordnet die Verhandlung an) ohne Voraussetzung, Frist oder Ausnahme
* @nicht-modelliert p40/abs2/satz1: Ladungspflicht (alle Parteien); die Form der Ladung regelt das AVG über § 62 Abs 1 VwGG, nicht dieser Satz; die Folge einer unterlassenen Ladung sagt der Text nicht
* @nicht-modelliert p40/abs3: Organisationsnorm (Verhandlung vor dem Senat) ohne Zahl; die Zahl der Mitglieder des Senats steht im Text zum ersten Teil des Gesetzes
* @nicht-modelliert p40/abs4/satz1: Grundsatz der Öffentlichkeit; die Ausnahmen stehen in `ausschlussZulaessig`
* @nicht-modelliert p40/abs4a: Organisationsnorm (Beschluss des Senates von Amts wegen oder auf Antrag einer Partei oder eines Zeugen) ohne Voraussetzung außer den Gründen des Abs 4
* @nicht-modelliert p40/abs4b: Hier nur der Zeitpunkt der Entfernung der Zuhörer „unmittelbar nach der Verkündung“ (unbestimmt); die Zahl der Vertrauenspersonen steht in `anspruchAufVertrauenspersonen`
* @nicht-modelliert p40/abs5/satz1: Organisationsnorm (Vorsitzender eröffnet, leitet, schließt die Verhandlung, Sitzungspolizei)
* @nicht-modelliert p40/abs5/satz2: Ablaufregel (Verhandlung beginnt mit dem Vortrag des Berichters) ohne prüfbare Voraussetzung
* @nicht-modelliert p40/abs5/satz3: Amtspflicht des Vorsitzenden zur vollständigen Erörterung: unbestimmter Rechtsbegriff ohne Maßstab
* @nicht-modelliert p40/abs5/satz4: Befugnis der Senatsmitglieder, Fragen zu stellen, ohne Voraussetzung
* @nicht-modelliert p40/abs6: Organisationsnorm (Beschluss über Einwendungen und Anträge im Laufe des Verfahrens) ohne Frist und Voraussetzung
* @nicht-modelliert p40/abs6a/satz2: Verweis auf die Geschäftsordnung (§ 19, im Text zum ersten Teil des Gesetzes), deren Inhalt hier nicht vorliegt

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 39 bis 41 VwGG (Verhandlung, Absehen von der Verhandlung, Ausschluss der Öffentlichkeit, Niederschrift, Prüfungsumfang), OGH RS0082048, EGMR RS0121317, RS0120986 | `verhandlungspflicht_faelle`, `absehenMoeglich_faelle`, `ausschlussZulaessig_faelle`, `einverstaendnisGilt_grenzen`, `niederschriftVollstaendig_faelle`, `bindungAnSachverhalt_faelle`

namespace AustrianLawLean.VwGG.Verhandlung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen
open AustrianLawLean.VwGG.Einstellung (pruefungsgegenstand)

/-! ## § 39 VwGG: Verhandlung -/

/-- Wer den Antrag auf Verhandlung stellt (§ 39 Abs 1 Z 1). -/
inductive Antragsteller where
  /-- Der Revisionswerber (innerhalb der Revisionsfrist). -/
  | revisionswerber
  /-- Eine andere Partei (innerhalb der Frist zur Erstattung der Revisionsbeantwortung). -/
  | anderePartei
  deriving DecidableEq, Repr

/-- § 39 Abs 1 Z 1 Satz 1 VwGG: Der Revisionswerber muss den Antrag innerhalb der Revisionsfrist, eine andere Partei innerhalb der Frist zur Erstattung der Revisionsbeantwortung
    stellen. Die Fristenden sind Eingaben (Tageszahlen). Wahr: zeitgerecht.
    @key p39/abs1/z1/satz1 -/
def antragZeitgerecht (a : Antragsteller) (revisionsfristEnde beantwortungsfristEnde antragstag : Tag) : Bool :=
  match a with
  | .revisionswerber => decide (antragstag ≤ revisionsfristEnde)
  | .anderePartei => decide (antragstag ≤ beantwortungsfristEnde)

/-- **Satz (Grenzfälle, beidseitig):** Am Endtag zeitgerecht, am Tag danach nicht, für beide Antragsteller mit ihrer Frist. -/
theorem antragZeitgerecht_grenzen :
    antragZeitgerecht .revisionswerber 100 140 100 = true ∧ antragZeitgerecht .revisionswerber 100 140 101 = false ∧
    antragZeitgerecht .anderePartei 100 140 140 = true ∧ antragZeitgerecht .anderePartei 100 140 141 = false := by
  decide

/-- § 39 Abs 1 Z 1 Satz 2 VwGG: Ein Antrag kann nur mit Zustimmung der anderen Parteien zurückgezogen werden. Wahr: Satz 2 steht der Zurückziehung nicht entgegen
    (alle anderen Parteien haben zugestimmt).
    @key p39/abs1/z1/satz2 -/
def zurueckziehungErlaubt (andereParteien zugestimmt : Nat) : Bool := decide (andereParteien ≤ zugestimmt)

/-- **Satz (Grenzfälle, beidseitig):** Nur wenn alle zugestimmt haben. -/
theorem zurueckziehungErlaubt_grenzen :
    zurueckziehungErlaubt 2 2 = true ∧ zurueckziehungErlaubt 2 1 = false ∧ zurueckziehungErlaubt 0 0 = true := by
  decide

/-- Ob nach § 39 Abs 1 eine Verhandlung durchzuführen ist. -/
inductive Verhandlungspflicht where
  /-- Eine Verhandlung ist durchzuführen. -/
  | durchzufuehren
  /-- Abs 1 begründet keine Pflicht (kein Verbot). -/
  | keinePflicht
  /-- Es hängt an einer offenen Wertung. -/
  | offen
  /-- Das Vorverfahren ist noch nicht abgeschlossen. -/
  | vorverfahrenLaeuft
  deriving DecidableEq, Repr

/-- § 39 Abs 1 Satz 1, Z 1 und Z 2 VwGG: Nach Abschluss des Vorverfahrens ist zu verhandeln, wenn ein zeitgerechter und nicht wirksam zurückgezogener Antrag vorliegt (Z 1) oder der Berichter oder
    der Vorsitzende die Verhandlung für zweckmäßig erachtet (`zweckmaessig`, Wertung) oder der Senat sie beschließt (Z 2). Dieses Ergebnis gilt vorbehaltlich des
    § 39 Abs 2 (Absehen trotz Antrag): siehe `verhandlungspflichtNachAbs2`.
    @key p39/abs1/satz1
    @key p39/abs1/z1/satz1
    @key p39/abs1/z2 -/
def verhandlungspflicht (vorverfahrenAbgeschlossen antragZeitgerechtGestellt antragWirksamZurueckgezogen : Bool) (zweckmaessig : Wertung)
    (senatBeschliesst : Bool) : Verhandlungspflicht :=
  if !vorverfahrenAbgeschlossen then .vorverfahrenLaeuft
  else match Wertung.oder (Wertung.ofBool (antragZeitgerechtGestellt && !antragWirksamZurueckgezogen)) (Wertung.oder zweckmaessig (Wertung.ofBool senatBeschliesst)) with
    | .ja => .durchzufuehren
    | .nein => .keinePflicht
    | .offen => .offen

/-- **Satz (alle Ausgänge, feststehend schlägt offen):** Antrag, Senatsbeschluss, offene Zweckmäßigkeit, keine Gründe, laufendes Vorverfahren; ein feststehender Grund schlägt die
    offene Zweckmäßigkeit; ein wirksam zurückgezogener Antrag trägt nicht. -/
theorem verhandlungspflicht_faelle :
    verhandlungspflicht true true false .nein false = .durchzufuehren ∧ verhandlungspflicht true false false .nein true = .durchzufuehren ∧
    verhandlungspflicht true true false .offen false = .durchzufuehren ∧ verhandlungspflicht true false false .offen false = .offen ∧
    verhandlungspflicht true false false .nein false = .keinePflicht ∧ verhandlungspflicht true true true .nein false = .keinePflicht ∧
    verhandlungspflicht false true false .ja true = .vorverfahrenLaeuft := by
  decide

/-- Die Art der beabsichtigten Erledigung, soweit § 39 Abs 2 sie unterscheidet. -/
inductive Erledigung where
  /-- Einstellung (§ 33). -/
  | einstellung
  /-- Zurückweisung (§ 34). -/
  | zurueckweisung
  /-- Abweisung ohne weiteres Verfahren (§ 35 Abs 1). -/
  | abweisungOhneVerfahren
  /-- Aufhebung ohne weiteres Verfahren (§ 35 Abs 2). -/
  | aufhebungOhneVerfahren
  /-- Aufhebung wegen Rechtswidrigkeit infolge Unzuständigkeit des Verwaltungsgerichts (§ 42 Abs 2 Z 2). -/
  | aufhebungUnzustaendigkeit
  /-- Aufhebung wegen Rechtswidrigkeit infolge Verletzung von Verfahrensvorschriften (§ 42 Abs 2 Z 3). -/
  | aufhebungVerfahrensvorschriften
  /-- Aufhebung wegen Rechtswidrigkeit des Inhalts nach der ständigen Rechtsprechung. -/
  | aufhebungStaendigeRechtsprechung
  /-- Jede andere Aufhebung. -/
  | aufhebungSonstige
  /-- Jede andere Erledigung (Abweisung, Entscheidung in der Sache). -/
  | sonstige
  deriving DecidableEq, Repr

/-- Ist die Erledigung eine Aufhebung? -/
def Erledigung.istAufhebung : Erledigung → Bool
  | .aufhebungOhneVerfahren => true
  | .aufhebungUnzustaendigkeit => true
  | .aufhebungVerfahrensvorschriften => true
  | .aufhebungStaendigeRechtsprechung => true
  | .aufhebungSonstige => true
  | _ => false

/-- § 39 Abs 2 Z 1 bis 6 VwGG: Der Verwaltungsgerichtshof kann ungeachtet eines Parteiantrags von der Verhandlung absehen, wenn eingestellt oder zurückgewiesen wird (Z 1), ohne weiteres Verfahren
    abgewiesen oder aufgehoben wird (Z 1a), wegen Unzuständigkeit (Z 2), wegen Verfahrensvorschriften (Z 3) oder nach der ständigen Rechtsprechung (Z 4) aufgehoben wird, keine andere Partei eine
    Revisionsbeantwortung eingebracht hat und aufzuheben ist (Z 5), oder die Akten erkennen lassen, dass die Erörterung nichts weiter klärt und Art 6 EMRK und Art 47 GRC nicht entgegenstehen (Z 6,
    zwei Wertungen). `ja`: Absehen ist möglich; `nein`: keiner der Gründe; ob der Gerichtshof davon Gebrauch macht, ist sein Ermessen.
    @key p39/abs2/z1
    @key p39/abs2/z1a
    @key p39/abs2/z2
    @key p39/abs2/z3
    @key p39/abs2/z4
    @key p39/abs2/z5
    @key p39/abs2/z6 -/
def absehenMoeglich (e : Erledigung) (keineBeantwortungEingebracht : Bool) (erorterungKlaertNichts konventionEntgegen : Wertung) : Wertung :=
  let z1bis4 : Bool :=
    match e with
    | .einstellung => true
    | .zurueckweisung => true
    | .abweisungOhneVerfahren => true
    | .aufhebungOhneVerfahren => true
    | .aufhebungUnzustaendigkeit => true
    | .aufhebungVerfahrensvorschriften => true
    | .aufhebungStaendigeRechtsprechung => true
    | _ => false
  Wertung.oder (Wertung.ofBool z1bis4)
    (Wertung.oder (Wertung.ofBool (keineBeantwortungEingebracht && e.istAufhebung))
      (Wertung.und erorterungKlaertNichts (Wertung.nicht konventionEntgegen)))

/-- **Satz (alle Ausgänge):** Z 1 bis 4 je mit ihrer Erledigungsart; Z 5 mit jeder anderen Aufhebung ohne Beantwortung; Z 6 mit beiden Wertungen; sonst nein oder offen. -/
theorem absehenMoeglich_faelle :
    absehenMoeglich .einstellung false .nein .ja = .ja ∧ absehenMoeglich .zurueckweisung false .nein .ja = .ja ∧
    absehenMoeglich .abweisungOhneVerfahren false .nein .ja = .ja ∧ absehenMoeglich .aufhebungUnzustaendigkeit false .nein .ja = .ja ∧
    absehenMoeglich .aufhebungSonstige true .nein .ja = .ja ∧ absehenMoeglich .aufhebungSonstige false .nein .ja = .nein ∧
    absehenMoeglich .sonstige true .nein .ja = .nein ∧ absehenMoeglich .sonstige false .ja .nein = .ja ∧
    absehenMoeglich .sonstige false .ja .ja = .nein ∧ absehenMoeglich .sonstige false .ja .offen = .offen ∧
    absehenMoeglich .aufhebungOhneVerfahren false .nein .ja = .ja ∧ absehenMoeglich .aufhebungVerfahrensvorschriften false .nein .ja = .ja ∧
    absehenMoeglich .aufhebungStaendigeRechtsprechung false .nein .ja = .ja := by
  decide

/-- **Satz (alle Erledigungsarten):** Aufhebung sind die fünf Aufhebungsarten, nicht die übrigen. -/
theorem istAufhebung_faelle :
    Erledigung.istAufhebung .aufhebungOhneVerfahren = true ∧ Erledigung.istAufhebung .aufhebungUnzustaendigkeit = true ∧
    Erledigung.istAufhebung .aufhebungVerfahrensvorschriften = true ∧ Erledigung.istAufhebung .aufhebungStaendigeRechtsprechung = true ∧
    Erledigung.istAufhebung .aufhebungSonstige = true ∧ Erledigung.istAufhebung .einstellung = false ∧
    Erledigung.istAufhebung .zurueckweisung = false ∧ Erledigung.istAufhebung .abweisungOhneVerfahren = false ∧
    Erledigung.istAufhebung .sonstige = false := by
  decide

/-- **Satz (feststehend schlägt offen):** Ist die Erledigungsart eine der Z 1 bis 4, kommt es auf die offenen Wertungen der Z 6 nicht an. -/
theorem absehenMoeglich_feststehend_schlaegt_offen (b : Bool) :
    absehenMoeglich .einstellung b .offen .offen = .ja ∧ absehenMoeglich .aufhebungStaendigeRechtsprechung b .offen .offen = .ja := by
  cases b <;> decide

/-- § 39 Abs 1 und Abs 2 VwGG, verbundene Sicht: Eine Pflicht zur Verhandlung allein aus einem Parteiantrag (Abs 1 Z 1; `nurAufAntrag`: weder Zweckmäßigkeit noch
    Senatsbeschluss tragen sie) steht unter dem Vorbehalt des Abs 2: Liegt einer der Gründe zum Absehen vor (`absehen`, Wertung aus `absehenMoeglich`), entfällt sie
    ungeachtet des Antrags. Ist das Absehen feststehend möglich, bleibt keine Pflicht; ist es offen, bleibt auch die Pflicht offen. Jede andere Lage von Abs 1 bleibt unberührt.
    Ob der Gerichtshof von der Möglichkeit Gebrauch macht, ist sein Ermessen (siehe Spannungen).
    @key p39/abs2/satz1 -/
def verhandlungspflichtNachAbs2 (p : Verhandlungspflicht) (nurAufAntrag : Bool) (absehen : Wertung) : Verhandlungspflicht :=
  match p, nurAufAntrag, absehen with
  | .durchzufuehren, true, .ja => .keinePflicht
  | .durchzufuehren, true, .offen => .offen
  | q, _, _ => q

/-- **Satz (Vorbehalt des Abs 2):** Ein reiner Antrag verpflichtet nicht, wenn Absehen möglich ist; ist es offen, bleibt die Pflicht offen; Zweckmäßigkeit oder Senatsbeschluss
    (nicht nur Antrag) bleiben bestehen; ein laufendes Vorverfahren und eine nicht begründete Pflicht bleiben unberührt. -/
theorem verhandlungspflichtNachAbs2_faelle :
    verhandlungspflichtNachAbs2 .durchzufuehren true .ja = .keinePflicht ∧ verhandlungspflichtNachAbs2 .durchzufuehren true .offen = .offen ∧
    verhandlungspflichtNachAbs2 .durchzufuehren true .nein = .durchzufuehren ∧ verhandlungspflichtNachAbs2 .durchzufuehren false .ja = .durchzufuehren ∧
    verhandlungspflichtNachAbs2 .keinePflicht true .ja = .keinePflicht ∧ verhandlungspflichtNachAbs2 .vorverfahrenLaeuft true .ja = .vorverfahrenLaeuft := by
  decide

/-- § 39 Abs 3 VwGG: Hat eine Verhandlung vor dem Fünfersenat stattgefunden, ist sie vor dem verstärkten Senat nur zu wiederholen, wenn der verstärkte Senat dies beschließt. `none`: ohne Verhandlung
    vor dem Fünfersenat regelt Abs 3 nichts.
    @key p39/abs3 -/
def wiederholung (verhandlungVorFuenfersenat verstaerkterSenatBeschliesst : Bool) : Option Bool :=
  if verhandlungVorFuenfersenat then some verstaerkterSenatBeschliesst else none

/-- **Satz (alle Ausgänge).** -/
theorem wiederholung_faelle :
    wiederholung true true = some true ∧ wiederholung true false = some false ∧ wiederholung false true = none := by
  decide

/-! ## § 40 VwGG: Verfahren der Verhandlung -/

/-- § 40 Abs 2 Satz 2 VwGG: Das Ausbleiben von Parteien steht der Verhandlung und Entscheidung nicht entgegen. Eingänge: ordnungsgemäß geladen, Partei ausgeblieben. `some true`: durchführbar;
    `none`: ohne ordnungsgemäße Ladung sagt Abs 2 nichts.
    Bewusst unabhängig vom zweiten Eingang: Ob die Partei erscheint, ist nach dem Satz ohne Einfluss.
    @key p40/abs2/satz2 -/
def verhandlungDurchfuehrbar : Bool → Bool → Option Bool
  | true, _ => some true
  | false, _ => none

/-- **Satz (Ausbleiben unerheblich):** Mit Ladung ist die Verhandlung durchführbar, ob die Partei erscheint oder ausbleibt; ohne Ladung sagt der Satz nichts. -/
theorem verhandlungDurchfuehrbar_faelle (a : Bool) :
    verhandlungDurchfuehrbar true a = some true ∧ verhandlungDurchfuehrbar false a = none := by
  cases a <;> decide

/-- Die in § 40 Abs 4 Satz 2 genannten Gründe für den Ausschluss der Öffentlichkeit. -/
inductive Ausschlussgrund where
  /-- Sittlichkeit. -/
  | sittlichkeit
  /-- Öffentliche Ordnung. -/
  | oeffentlicheOrdnung
  /-- Nationale Sicherheit. -/
  | nationaleSicherheit
  /-- Wahrung von Geschäfts- und Betriebsgeheimnissen. -/
  | geschaeftsUndBetriebsgeheimnis
  /-- Schutz Jugendlicher. -/
  | schutzJugendlicher
  /-- Privatleben einer Partei, eines Opfers, eines Zeugen oder eines Dritten. -/
  | privatleben
  /-- Jeder andere Grund. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 40 Abs 4 Satz 2 VwGG: Die Öffentlichkeit darf nur so weit ausgeschlossen werden, als dies aus einem der aufgezählten Gründe geboten ist. `geboten`: Wertung. Ein anderer Grund
    ist ausgeschlossen (`nein`).
    @key p40/abs4/satz2 -/
def ausschlussZulaessig (g : Ausschlussgrund) (geboten : Wertung) : Wertung :=
  match g with
  | .sonstiger => .nein
  | _ => geboten

/-- **Satz (alle Ausgänge):** Ein aufgezählter Grund nach der Wertung; ein anderer Grund nie, auch bei offener Wertung. -/
theorem ausschlussZulaessig_faelle :
    ausschlussZulaessig .sittlichkeit .ja = .ja ∧ ausschlussZulaessig .privatleben .nein = .nein ∧
    ausschlussZulaessig .nationaleSicherheit .offen = .offen ∧ ausschlussZulaessig .sonstiger .ja = .nein ∧
    ausschlussZulaessig .sonstiger .offen = .nein := by
  decide

/-- § 40 Abs 4b VwGG: Nach dem Ausschluss können die Parteien verlangen, dass je drei Personen ihres Vertrauens die Teilnahme gestattet wird. Die Zahl der Personen, deren Teilnahme eine Partei
    verlangen kann, ist höchstens drei.
    @key p40/abs4b -/
def anspruchAufVertrauenspersonen (verlangt : Nat) : Nat := min verlangt 3

/-- **Satz (Grenzfälle, beidseitig):** Bis drei voll, vier nur drei. -/
theorem anspruchAufVertrauenspersonen_grenzen :
    anspruchAufVertrauenspersonen 2 = 2 ∧ anspruchAufVertrauenspersonen 3 = 3 ∧ anspruchAufVertrauenspersonen 4 = 3 := by
  decide

/-- § 40 Abs 4c VwGG: Wurde die Öffentlichkeit ausgeschlossen, ist es untersagt, daraus Umstände weiterzuverbreiten, soweit dies aus den Gründen des Abs 4 geboten ist (Wertung). `none`: ohne Ausschluss
    ordnet Abs 4c nichts an (`none`, nicht „offen“).
    @key p40/abs4c -/
def verbreitungsverbot (oeffentlichkeitAusgeschlossen : Bool) (gebotenAusGruendenAbs4 : Wertung) : Option Wertung :=
  if oeffentlichkeitAusgeschlossen then some gebotenAusGruendenAbs4 else none

/-- **Satz (alle Ausgänge):** Nach Ausschluss nach der Wertung; ohne Ausschluss nicht geregelt. -/
theorem verbreitungsverbot_faelle :
    verbreitungsverbot true .ja = some .ja ∧ verbreitungsverbot true .nein = some .nein ∧ verbreitungsverbot true .offen = some .offen ∧
    verbreitungsverbot false .ja = none := by
  decide

/-- § 40 Abs 6a Satz 1 VwGG: Die Verhandlung kann mit Einverständnis der Parteien nach Maßgabe der technischen Möglichkeiten unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung
    durchgeführt werden, es sei denn, das persönliche Erscheinen ist zweckmäßiger oder aus besonderen Gründen erforderlich (Wertung). `ja`: möglich.
    @key p40/abs6a/satz1 -/
def videoverhandlungMoeglich (einverstaendnis technischMoeglich : Bool) (persoenlichesErscheinenZweckmaessigOderErforderlich : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (einverstaendnis && technischMoeglich)) (Wertung.nicht persoenlichesErscheinenZweckmaessigOderErforderlich)

/-- **Satz (alle Ausgänge, feststehend schlägt offen):** Ohne Einverständnis oder Technik nein, auch bei offener Wertung. -/
theorem videoverhandlungMoeglich_faelle :
    videoverhandlungMoeglich true true .nein = .ja ∧ videoverhandlungMoeglich true true .ja = .nein ∧
    videoverhandlungMoeglich true true .offen = .offen ∧ videoverhandlungMoeglich false true .offen = .nein ∧
    videoverhandlungMoeglich true false .offen = .nein := by
  decide

/-- § 40 Abs 6a Satz 3 VwGG: Das Einverständnis gilt als erteilt, soweit die Parteien nicht innerhalb einer vom Verwaltungsgerichtshof festgesetzten angemessenen Frist (`fristEnde`)
    widersprechen. `widerspruchAm`: Tag des Widerspruchs (`none`: keiner).
    @key p40/abs6a/satz3 -/
def einverstaendnisGilt (fristEnde : Tag) (widerspruchAm : Option Tag) : Bool :=
  match widerspruchAm with
  | none => true
  | some t => decide (fristEnde < t)

/-- **Satz (Grenzfälle, beidseitig):** Ohne Widerspruch gilt es; ein Widerspruch am Endtag beseitigt es, einen Tag später nicht mehr (Lesart, siehe Spannungen). -/
theorem einverstaendnisGilt_grenzen :
    einverstaendnisGilt 100 none = true ∧ einverstaendnisGilt 100 (some 100) = false ∧ einverstaendnisGilt 100 (some 101) = true := by
  decide

/-- § 40 Abs 7 VwGG: Über jede Verhandlung ist eine Niederschrift anzufertigen; sie enthält die Namen der Mitglieder des Senates, des Schriftführers, der Parteien und ihrer Vertreter sowie die wesentlichen
    Vorkommnisse, insbesondere Anträge, und ist vom Vorsitzenden und vom Schriftführer zu unterfertigen. Wahr: alle sechs Bestandteile liegen vor.
    @key p40/abs7/satz1
    @key p40/abs7/satz2 -/
def niederschriftVollstaendig (senatsnamen schriftfuehrername parteienUndVertreter vorkommnisseUndAntraege unterfertigtVorsitzender unterfertigtSchriftfuehrer : Bool) : Bool :=
  senatsnamen && schriftfuehrername && parteienUndVertreter && vorkommnisseUndAntraege && unterfertigtVorsitzender && unterfertigtSchriftfuehrer

/-- **Satz (beidseitig):** Vollständig nur, wenn nichts fehlt; je ein fehlender Bestandteil macht sie unvollständig. -/
theorem niederschriftVollstaendig_faelle :
    niederschriftVollstaendig true true true true true true = true ∧ niederschriftVollstaendig false true true true true true = false ∧
    niederschriftVollstaendig true false true true true true = false ∧ niederschriftVollstaendig true true false true true true = false ∧
    niederschriftVollstaendig true true true false true true = false ∧ niederschriftVollstaendig true true true true false true = false ∧
    niederschriftVollstaendig true true true true true false = false := by
  decide

/-- Wer über die Vertagung entscheidet. -/
inductive Organ where
  /-- Der Senat (im Zuge der Verhandlung). -/
  | senat
  /-- Der Vorsitzende (sonst). -/
  | vorsitzender
  deriving DecidableEq, Repr

/-- Die Vertagung nach § 40 Abs 8. -/
structure Vertagung where
  /-- Das zuständige Organ. -/
  organ : Organ
  /-- Zulässig nur aus erheblichen Gründen (Wertung). -/
  zulaessig : Wertung
  deriving DecidableEq, Repr

/-- § 40 Abs 8 VwGG: Eine Verhandlung darf nur aus erheblichen Gründen (Wertung) vertagt werden; im Zuge einer Verhandlung beschließt die Vertagung der Senat, sonst verfügt sie der Vorsitzende.
    @key p40/abs8 -/
def vertagung (imZugeDerVerhandlung : Bool) (erheblicherGrund : Wertung) : Vertagung :=
  ⟨if imZugeDerVerhandlung then .senat else .vorsitzender, erheblicherGrund⟩

/-- **Satz (alle Ausgänge).** -/
theorem vertagung_faelle :
    vertagung true .ja = ⟨.senat, .ja⟩ ∧ vertagung false .nein = ⟨.vorsitzender, .nein⟩ ∧ vertagung true .offen = ⟨.senat, .offen⟩ := by
  decide

/-! ## § 41 VwGG: Prüfungsumfang -/

/-- § 41 Satz 1 VwGG: Soweit nicht Rechtswidrigkeit infolge Unzuständigkeit des Verwaltungsgerichts oder infolge Verletzung von Verfahrensvorschriften vorliegt (§ 42 Abs 2 Z 2 und 3), prüft der
    Verwaltungsgerichtshof auf Grund des vom Verwaltungsgericht angenommenen Sachverhalts. `some true`: Er ist die Grundlage; `none`: Bei Unzuständigkeit oder Verfahrensmangel ordnet § 41 nichts an.
    @key p41/t1/satz1 -/
def bindungAnSachverhalt (unzustaendigkeit verfahrensmangel : Bool) : Option Bool :=
  if unzustaendigkeit || verfahrensmangel then none else some true

/-- **Satz (alle Ausgänge).** -/
theorem bindungAnSachverhalt_faelle :
    bindungAnSachverhalt false false = some true ∧ bindungAnSachverhalt true false = none ∧
    bindungAnSachverhalt false true = none ∧ bindungAnSachverhalt true true = none := by
  decide

/-- § 41 Satz 1 VwGG: Geprüft wird im Rahmen der geltend gemachten Revisionspunkte (§ 28 Abs 1 Z 4) bzw. der Erklärung über den Umfang der Anfechtung (§ 28 Abs 2). Dieselbe Rechnung wie bei den
    vorgebrachten Gründen in § 34 Abs 1a (`AustrianLawLean.VwGG.Einstellung.pruefungsgegenstand`).
    @key p41/t1/satz1 -/
def imRahmenDerRevisionspunkte (punkt : Nat) (geltendGemachtePunkte : List Nat) : Option Bool := pruefungsgegenstand punkt geltendGemachtePunkte

/-- **Satz (beidseitig):** Ein geltend gemachter Punkt ist Gegenstand, ein anderer nicht (`none`). -/
theorem imRahmenDerRevisionspunkte_faelle :
    imRahmenDerRevisionspunkte 1 [1, 2] = some true ∧ imRahmenDerRevisionspunkte 3 [1, 2] = none := by
  decide

/-- § 41 Satz 2 VwGG: Hält der Verwaltungsgerichtshof Gründe für maßgebend, die einer Partei bisher nicht bekannt gegeben wurden (`gruendeKoennenMassgebendSein`, Wertung), hat er die Parteien darüber zu hören.
    `ja`: Anhörung nötig; `nein`: nicht nötig.
    @key p41/t1/satz2 -/
def anhoerungNoetig (gruendeKoennenMassgebendSein : Wertung) (bisherBekanntGegeben : Bool) : Wertung :=
  Wertung.und gruendeKoennenMassgebendSein (Wertung.ofBool (!bisherBekanntGegeben))

/-- § 41 Satz 2 VwGG, zweiter Teil: Erforderlichenfalls ist eine Vertagung anzuordnen. Sie kommt nur in Betracht, wenn die Anhörung nötig ist (`anhoerung`, Wertung aus `anhoerungNoetig`)
    und die Vertagung erforderlich ist (`vertagungErforderlich`, Wertung). Ohne nötige Anhörung ist keine Vertagung anzuordnen.
    @key p41/t1/satz2 -/
def vertagungNachAnhoerung (anhoerung vertagungErforderlich : Wertung) : Wertung :=
  Wertung.und anhoerung vertagungErforderlich

/-- **Satz (alle Ausgänge, feststehend schlägt offen):** Ohne nötige Anhörung keine Vertagung, auch bei offener Erforderlichkeit; mit nötiger Anhörung entscheidet die Erforderlichkeit. -/
theorem vertagungNachAnhoerung_faelle :
    vertagungNachAnhoerung .nein .offen = .nein ∧ vertagungNachAnhoerung .ja .ja = .ja ∧ vertagungNachAnhoerung .ja .nein = .nein ∧
    vertagungNachAnhoerung .ja .offen = .offen ∧ vertagungNachAnhoerung .offen .nein = .nein := by
  decide

/-- **Satz (alle Ausgänge, feststehend schlägt offen):** Bereits bekannt gegebene Gründe: keine Anhörung, auch bei offener Wertung. -/
theorem anhoerungNoetig_faelle :
    anhoerungNoetig .ja false = .ja ∧ anhoerungNoetig .ja true = .nein ∧ anhoerungNoetig .offen true = .nein ∧
    anhoerungNoetig .offen false = .offen ∧ anhoerungNoetig .nein false = .nein := by
  decide

end AustrianLawLean.VwGG.Verhandlung
