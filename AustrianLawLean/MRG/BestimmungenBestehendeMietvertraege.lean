import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.UebergangAnknuepfung
import AustrianLawLean.MRG.Ausserkrafttreten
import AustrianLawLean.MRG.Mietzins

/-!
# Bestimmungen über bestehende Mietverträge und Übergangsregelung (§§ 43, 45, 46, 46a, 46b, 46c MRG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, MRG (Gesetzesnummer `10002531`): § 43 (`NOR12032533`), § 45 (`NOR40080543`), § 46 (`NOR40080544`), § 46a (`NOR40080545`), § 46b (`NOR40021896`), § 46c (`NOR12037229`).

Zitate:
* **§ 43 MRG:**
  * § 43 Abs 1: „Insoweit im folgenden nichts anderes bestimmt ist, gilt das I. Hauptstück auch für Mietverträge, die vor dem Inkrafttreten dieses Bundesgesetzes geschlossen worden sind.“
  * § 43 Abs 2: „Ist eine vor dem Inkrafttreten dieses Bundesgesetzes geschlossene Vereinbarung über die Höhe des Mietzinses nach den bisher in Geltung gestandenen Vorschriften rechtsunwirksam, so sind diesbezüglich die bisher in Geltung gestandenen Vorschriften weiter anzuwenden.“
* **§ 45 MRG:**
  * § 45 Abs 1 Satz 1: „Im Fall eines vor dem 1. März 1994 geschlossenen Hauptmietvertrags kann der Vermieter den Hauptmietzins für eine Wohnung der Ausstattungskategorie A oder eine Geschäftsräumlichkeit auf 1,75 Euro … , für eine Wohnung der Ausstattungskategorie B auf 1,32 Euro … , für eine Wohnung der Ausstattungskategorie C oder eine Wohnung der Ausstattungskategorie D in brauchbarem Zustand auf 0,88 Euro … und für eine Wohnung der Ausstattungskategorie D in nicht brauchbarem Zustand auf 0,66 Euro … , jeweils je Quadratmeter der Nutzfläche und Monat, anheben, wenn der bisherige Hauptmietzins unter dem jeweils anzuwendenden Betrag liegt.“
  * § 45 Abs 1 Satz 2: „Die angeführten Beträge valorisieren sich entsprechend der Regelung des § 16 Abs. 6.“
  * § 45 Abs 1 Satz 3: „Die Anhebung ist aber nur dann zulässig, wenn sich der Mietgegenstand in einem Gebäude befindet, für das weder eine Abbruchbewilligung noch ein Abbruchauftrag der Baubehörde vorliegt.“
  * § 45 Abs 1 Satz 4: „Eine sich aus der Anhebung ergebende Unwirksamkeit des Hauptmietzinses ist innerhalb der in § 16 Abs. 8 genannten Fristen ab dem Anhebungsbegehren gerichtlich (bei der Gemeinde, § 39) geltend zu machen.“
  * § 45 Abs 2 Satz 1: „Ist der nach § 16 Abs. 1 und 9 zulässige Hauptmietzins bei einer Geschäftsräumlichkeit niedriger als 2,64 Euro … je Quadratmeter der Nutzfläche und Monat, so kann der Vermieter abweichend von Abs. 1 den Hauptmietzins nur auf zwei Drittel des nach § 16 Abs. 1 und 9 zulässigen Betrags anheben.“
  * § 45 Abs 2 Satz 2: „Der Betrag von 2,64 Euro … valorisiert sich entsprechend der Regelung des § 16 Abs. 6.“
  * § 45 Abs 2 Satz 3: „Der letzte Satz des Abs. 1 gilt entsprechend.“
  * § 45 Abs 3 Satz 1: „Der Vermieter hat sein Anhebungsbegehren dem Hauptmieter spätestens einen Monat vor dem Zinstermin, zu dem er die Anhebung fordert, schriftlich bekannt zu geben.“
  * § 45 Abs 3 Satz 2: „Begehrt der Vermieter die Anhebung für einen in § 1 Abs. 4 Z 1 genannten Mietgegenstand, so gelten für die Mietgegenstände dieses Hauses ab diesem Zeitpunkt die Bestimmungen des I. Hauptstücks mit Ausnahme der Bestimmungen über die Mietzinsbildung nach § 16 Abs. 2 bis 7 und 10 und über die Richtwerte nach dem Richtwertgesetz.“
  * § 45 Abs 3 Satz 3: „In diesen Fällen darf der Vermieter in der Hauptmietzinsabrechnung (§ 20) auch die Beträge als Ausgaben absetzen, die in den jeweiligen Verrechnungsjahren zur Amortisation der seinerzeit aufgewendeten Bau-, Grund- oder Aufschließungskosten zu entrichten sind.“
  * § 45 Abs 3 Satz 4: „(__________________________ Anm. 1: gemäß BGBl. II Nr. 296/2006 ab 1.9.2006: 1,93 Euro gemäß BGBl. II Nr. 295/2008 ab 1.9.2008: 2,04 Euro gemäß BGBl. II Nr. 218/2011 ab 1.8.2011: 2,15 Euro gemäß BGBl. II Nr. 62/2014 ab 1.4.2014: 2,27 Euro gemäß BGBl. II Nr. 10/2018 ab 1.2.2018: 2,39 Euro gemäß BGBl. II Nr. 138/2022 ab 1.4.2022: 2,52 Euro gemäß BGBl. II Nr. 209/2022 ab 1.6.2022: 2,66 Euro gemäß BGBl. II Nr. 363/2022 ab 1.11.2022: 2,81 Euro gemäß BGBl. II Nr. 170/2023 ab 1.7.2023: 2,96 Euro Anm. 2: ab 1.9.2006: 1,46 Euro ab 1.9.2008: 1,54 Euro ab 1.8.2011: 1,62 Euro ab 1.4.2014: 1,71 Euro ab 1.2.2018: 1,80 Euro ab 1.4.2022: 1,90 Euro ab 1.6.2022: 2,00 Euro ab 1.11.2022: 2,12 Euro ab 1.7.2023: 2,23 Euro Anm. 3: ab 1.9.2006: 0,97 Euro ab 1.9.2008: 1,03 Euro ab 1.8.2011: 1,08 Euro ab 1.4.2014: 1,14 Euro ab 1.2.2018: 1,20 Euro ab 1.4.2022: 1,27 Euro ab 1.6.2022: 1,34 Euro ab 1.11.2022: 1,41 Euro ab 1.7.2023: 1,49 Euro Anm. 4: ab 1.9.2006: 0,73 Euro ab 1.9.2008: 0,77 Euro ab 1.8.2011: 0,81 Euro ab 1.4.2014: 0,86 Euro ab 1.2.2018: 0,90 Euro ab 1.4.2022: 0,95 Euro ab 1.6.2022: 1,00 Euro ab 1.11.2022: 1,06 Euro ab 1.7.2023: 1,12 Euro Anm. 5: ab 1.9.2006: 2,91 Euro ab 1.9.2008: 3,08 Euro ab 1.8.2011: 3,25 Euro ab 1.4.2014: 3,43 Euro ab 1.2.2018: 3,60 Euro ab 1.4.2022: 3,80 Euro ab 1.6.2022: 4,01 Euro ab 1.11.2022: 4,23 Euro ab 1.7.2023: 4,47 Euro)“
* **§ 46 MRG:**
  * § 46 Abs 1 Satz 1: „Treten in einen am 1. März 1994 bestehenden Hauptmietvertrag über eine Wohnung der Ehegatte, der Lebensgefährte oder minderjährige Kinder (§ 42 ABGB) des bisherigen Hauptmieters allein oder gemeinsam mit anderen Angehörigen ein (§ 12 Abs. 1 und 2, § 14), so darf der Vermieter vom (von den) in das Hauptmietrecht Eintretenden weiterhin nur den Hauptmietzins begehren, den er ohne den Eintritt begehren dürfte.“
  * § 46 Abs 1 Satz 2: „Das gleiche gilt für den Eintritt auf Grund einer gerichtlichen Anordnung nach § 87 Abs. 2 des Ehegesetzes.“
  * § 46 Abs 2 Satz 1: „Treten in einen am 1. März 1994 bestehenden Hauptmietvertrag über eine Wohnung ausschließlich Personen ein, die in Abs. 1 nicht genannt sind, so darf der Vermieter vom (von den) in das Hauptmietrecht Eintretenden ab dem auf den Eintritt folgenden Zinstermin eine Erhöhung des bisherigen Hauptmietzinses bis zu dem für die Wohnung nach § 16 Abs. 2 bis 6 im Zeitpunkt des Eintritts zulässigen Betrag, höchstens aber 2,64 Euro … je Quadratmeter der Nutzfläche und Monat, verlangen, sofern der bisherige Hauptmietzins niedriger ist.“
  * § 46 Abs 2 Satz 2: „Dieser Höchstbetrag von 2,64 Euro … valorisiert sich entsprechend der Regelung des § 16 Abs. 6.“
  * § 46 Abs 2 Satz 3: „In den Fällen des Abs. 1 darf der Vermieter diese Erhöhung des bisherigen Hauptmietzinses ab dem Zinstermin begehren, zu dem alle in Abs. 1 genannten Eintretenden auf Dauer die Wohnung verlassen haben oder volljährig geworden sind.“
  * § 46 Abs 2 Satz 4: „Gleiches gilt, wenn Personen, die in Abs. 1 in dessen bis 28. Februar 1994 in Geltung gestandener Fassung genannt waren, nach dem 31. Dezember 1981 und vor dem 1. März 1994 in den Hauptmietvertrag eingetreten sind, aber erst nach dem 28. Februar 1994 die Wohnung auf Dauer verlassen haben oder volljährig geworden sind.“
  * § 46 Abs 2 Satz 5: „Die Anhebung des Hauptmietzinses ist aber solange nicht zulässig, als dem Hauptmieter – unter der Annahme einer sofortigen Beendigung des Mietverhältnisses – für vor dem 1. März 1994 getätigte Aufwendungen noch Ersatzansprüche nach § 10 zustünden, die der Mieter geltend macht und der Vermieter zu befriedigen nicht bereit ist.“
  * § 46 Abs 2 Satz 6: „Eine sich aus der Anhebung ergebende Unwirksamkeit des Hauptmietzinses ist innerhalb der in § 16 Abs. 8 genannten Fristen ab dem Anhebungsbegehren gerichtlich (bei der Gemeinde, § 39) geltend zu machen.“
  * § 46 Abs 2 Satz 7: „(___________________________ Anm 1: gemäß BGBl. II Nr. 296/2006 ab 1.9.2006: 2,91 Euro gemäß BGBl. II Nr. 295/2008 ab 1.9.2008: 3,08 Euro gemäß BGBl. II Nr. 218/2011 ab 1.8.2011: 3,25 Euro gemäß BGBl. II Nr. 62/2014 ab 1.4.2014: 3,43 Euro gemäß BGBl. II Nr. 10/2018 ab 1.2.2018: 3,60 Euro gemäß BGBl. II Nr. 138/2022 ab 1.4.2022: 3,80 Euro gemäß BGBl. II Nr. 209/2022 ab 1.6.2022: 4,01 Euro gemäß BGBl. II Nr. 363/2022 ab 1.11.2022: 4,23 Euro gemäß BGBl. II Nr. 170/2023 ab 1.7.2023: 4,47 Euro)“
* **§ 46a MRG:**
  * § 46a Abs 1: „Im Fall eines am 1. März 1994 bestehenden Hauptmietvertrags über eine Geschäftsräumlichkeit ist § 12a Abs. 3 mit der Maßgabe anzuwenden, daß solche Änderungen unberücksichtigt bleiben, die vor dem 1. Oktober 1993 eingetreten sind.“
  * § 46a Abs 2 Satz 1: „Im Fall eines am 1. März 1994 bestehenden Hauptmietvertrags über eine Geschäftsräumlichkeit darf der Vermieter, sofern der bisherige Hauptmietzins niedriger als der angemessene Hauptmietzins nach § 16 Abs. 1 ist, nach dem Tod des Hauptmieters von dessen Rechtsnachfolgern ab dem auf den Todesfall folgenden 1. Jänner die schrittweise Anhebung des bisherigen Hauptmietzinses bis zu dem für die Geschäftsräumlichkeit nach § 16 Abs. 1 zulässigen Betrag innerhalb von 15 Jahren in der Weise verlangen, daß der Hauptmietzins für jedes Kalenderjahr nach dem Todestag um jeweils ein Fünfzehntel des bis zum angemessenen Hauptmietzins nach § 16 Abs. 1 fehlenden Betrages angehoben wird, wobei eine Valorisierung dieses Betrages entsprechend der Regelung des § 16 Abs. 6 zu erfolgen hat, ein Überschreiten der Indexschwelle aber erst ab dem jeweils folgenden Kalenderjahr zu berücksichtigen ist.“
  * § 46a Abs 2 Satz 2: „Solange der Rechtsnachfolger des verstorbenen Hauptmieters das Unternehmen ohne Änderung der Art der Geschäftstätigkeit fortführt, ist bei Ermittlung des nach § 16 Abs. 1 angemessenen Hauptmietzinses die Art der im Mietgegenstand ausgeübten Geschäftstätigkeit zu berücksichtigen.“
  * § 46a Abs 3 Satz 1: „§ 12a Abs. 5 ist anzuwenden, wenn der Pachtvertrag nach dem 28. Februar 1994 abgeschlossen wurde.“
  * § 46a Abs 3 Satz 2: „Wenn der Hauptmieter einer Geschäftsräumlichkeit sein darin betriebenes Unternehmen vor dem 1. März 1994 verpachtet hat und das Pachtverhältnis nach dem 28. Februar 1994 noch aufrecht ist, darf der Vermieter, sofern der bisherige Hauptmietzins niedriger als der angemessene Hauptmietzins nach § 16 Abs. 1 ist, ab dem auf das Anhebungsbegehren folgenden 1. Jänner die schrittweise Anhebung des bisherigen Hauptmietzinses bis zu dem für die Geschäftsräumlichkeit nach § 16 Abs. 1 zulässigen Betrag innerhalb von 15 Jahren in der in Abs. 2 angeführten Weise verlangen.“
  * § 46a Abs 3 Satz 3: „Das Recht des Vermieters, die Entrichtung eines schrittweise angehobenen Hauptmietzinses zu verlangen, besteht nur für die Dauer des Pachtverhältnisses.“
  * § 46a Abs 4 Satz 1: „Hat eine juristische Person oder eine Personengesellschaft des Handelsrechts vor dem 1. Jänner 1968 eine Geschäftsräumlichkeit als Hauptmieter gemietet und war bei Vertragsabschluß eine freie Mietzinsvereinbarung nicht möglich, darf der Vermieter ab dem auf das Anhebungsbegehren folgenden 1. Jänner die schrittweise Anhebung des bisherigen Hauptmietzinses bis zu dem für Geschäftsräumlichkeiten nach § 16 Abs. 1 zulässigen Betrag innerhalb von 15 Jahren in der in Abs. 2 angeführten Weise verlangen, wenn der bisherige Hauptmietzins niedriger als der angemessene Hauptmietzins nach § 16 Abs. 1 ist und“
  * § 46a Abs 4 Z 1: „eine Änderung der rechtlichen und wirtschaftlichen Einflußmöglichkeiten im Sinne des § 12a Abs. 3 erfolgt ist und“
  * § 46a Abs 4 Z 2: „keine Mietzinsvereinbarung im Sinne des § 16 Abs. 1 Z 7 in der Stammfassung des Mietrechtsgesetzes oder anderer gleichartiger (zB § 38 WSG, § 16 Abs. 1 Z 4 MRG) mietrechtlicher Regelungen erfolgte oder“
  * § 46a Abs 4 Z 3: „keine Vereinbarung im Sinne der Z 2 geschlossen wurde, obwohl eine solche wegen einer Änderung des Vertrages über den Mietgegenstand möglich gewesen wäre.“
  * § 46a Abs 5 Satz 1: „Entstand durch die Veräußerung des in einer gemieteten Geschäftsräumlichkeit betriebenen Unternehmens ohne Übergang der Hauptmietrechte vor dem 1. Jänner 1982 ein Mietverhältnis, bei dem im Innenverhältnis zwischen dem Veräußerer und dem Erwerber des Unternehmens die Rechte und Pflichten aus dem Mietverhältnis an den Erwerber übertragen wurden, so darf der Vermieter, sofern der bisherige Hauptmietzins niedriger als der angemessene Hauptmietzins nach § 16 Abs. 1 ist, die schrittweise Anhebung des bisherigen Hauptmietzinses bis zu dem für die Geschäftsräumlichkeit nach § 16 Abs. 1 zulässigen Betrag innerhalb von 15 Jahren in der in Abs. 2 angeführten Weise ab dem auf das schriftliche Anhebungsbegehren folgenden 1. Jänner verlangen, wenn er mit dem Anhebungsbegehren den Erwerber des Unternehmens als neuen Hauptmieter anerkennt.“
  * § 46a Abs 5 Satz 2: „Mit dieser Anerkennung erlischt das Hauptmietverhältnis zum Veräußerer.“
  * § 46a Abs 6 Satz 1: „Im übrigen ist § 12a Abs. 7 auf die in Abs. 2 bis 5 geregelten Fälle sinngemäß anzuwenden.“
  * § 46a Abs 6 Satz 2: „Eine sich aus einer Anhebung nach Abs. 2 bis 5 ergebende Unwirksamkeit des Hauptmietzinses ist innerhalb der in § 16 Abs. 8 genannten Fristen ab dem jeweiligen Anhebungsbegehren gerichtlich (bei der Gemeinde, § 39) geltend zu machen.“
* **§ 46b MRG:**
  * § 46b Satz 1: „In allen Fällen, in denen der Vermieter nach §§ 46 und 46a die Anhebung des Hauptmietzinses verlangen darf, hat der Vermieter sein Anhebungsbegehren dem Hauptmieter spätestens einen Monat vor dem Zinstermin, zu dem er die Entrichtung des angehobenen Mietzinses fordert, schriftlich bekanntzugeben; im Fall einer schrittweisen Anhebung nach § 46a Abs. 2 bis 4 bewirkt ein verspätetes Anhebungsbegehren aber nicht den Verlust des Anhebungsrechts für das gesamte Kalenderjahr.“
  * § 46b Satz 2: „Die schriftliche Aufforderung hat die Höhe des angehobenen Hauptmietzinses und die Nutzfläche des Mietgegenstands sowie gegebenenfalls die der Anhebung für das jeweilige Jahr zugrunde liegende Berechnung zu enthalten.“
  * § 46b Satz 3: „Bei der Berechnung des angehobenen Hauptmietzinses sind Beträge, die einen halben Cent nicht übersteigen, auf den nächstniedrigeren ganzen Cent abzurunden und Beträge, die einen halben Cent übersteigen, auf den nächsthöheren ganzen Cent aufzurunden.“
* **§ 46c MRG:**
  * § 46c Satz 1: „Wenn die Voraussetzungen des § 16 Abs. 1 nicht vorliegen, sind dennoch Vereinbarungen über die Höhe des Hauptmietzinses für eine Wohnung ohne die Beschränkungen des § 16 Abs. 2 bis 4 und 6 bis zu dem für die Wohnung nach Größe, Art, Beschaffenheit, Lage, Ausstattungs- und Erhaltungszustand angemessenen Betrag auch weiterhin zulässig, wenn der Mietgegenstand eine Wohnung der Ausstattungskategorie A oder B in ordnungsgemäßem Zustand ist, deren Standard vom Vermieter nach dem 31. Dezember 1967 durch Zusammenlegung von Wohnungen der Ausstattungskategorie B, C oder D, durch eine andere bautechnische Aus- oder Umgestaltung größeren Ausmaßes einer Wohnung oder mehrerer Wohnungen der Ausstattungskategorien B, C oder D oder sonst unter Aufwendungen erheblicher Mittel angehoben wurde, oder wenn der Mietgegenstand eine Wohnung der Ausstattungskategorie C in ordnungsgemäßem Zustand ist, deren Standard vom Vermieter nach dem 31. Dezember 1967 durch Zusammenlegung von Wohnungen der Ausstattungskategorie D, durch eine andere bautechnische Aus- oder Umgestaltung größeren Ausmaßes einer Wohnung oder mehrerer Wohnungen der Ausstattungskategorie D oder sonst unter Aufwendung erheblicher Mittel angehoben wurde, sofern der Vermieter die Arbeiten zur Standardanhebung vor dem 1. Oktober 1993 tatsächlich begonnen hat.“
  * § 46c Satz 2: „Die Beschränkungen des § 16 Abs. 2 bis 4 und 6 werden jedoch sowohl für bestehende, nach dem 28. Februar 1994 geschlossene als auch für neue Mietverträge wieder wirksam, sobald nach dem Abschluß der Arbeiten zur Standardanhebung ein Zeitraum von zwanzig Jahren verstrichen ist.“
  * § 46c Satz 3: „Bei Ermittlung des nach Ablauf dieses zwanzigjährigen Zeitraums zulässigen Hauptmietzinses sind die Verhältnisse am Ende dieses Zeitraums zugrunde zu legen; zuvor vom Hauptmieter getätigte Aufwendungen zur Verbesserung des Mietgegenstands sind aber angemessen zu berücksichtigen, soweit sie über diesen Zeitpunkt hinaus von objektivem Nutzen sind.“


Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Gelesen sind die hier aufgeführten Rechtssätze; die übrigen Rechtssätze des RIS-Abrufs zu diesen Paragraphen (u. a. zur Verfassungsmäßigkeit, zu Einzelfällen der Anhebung und zur Beweisführung) wurden nicht übernommen und sind hier nicht wiedergegeben. VwGH und VfGH nicht abgefragt.
Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 43 (34 Treffer), § 45 (67 Treffer), § 46 (29 Treffer), § 46a (77 Treffer), § 46b (6 Treffer), § 46c (8 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 43, OGH **RS0067979** (`ECLI:AT:OGH0002:1984:RS0067979`, 7Ob657/84; 5Ob53/84; 1Ob633/85; 2Ob670/84; 5Ob107/85; 5Ob112/85; 5Ob113/85; 5Ob22/86; 5Ob24/86; 5Ob48/86; 5Ob15/86 (5Ob16/86; 5Ob17/86); 5Ob42/86; 5Ob51/86; 5Ob60/86; 5Ob139/86; 5Ob27/89; 4Ob238/99z; 5Ob2/00f; 5Ob197/25v; 5Ob132/25k; 2026-04-14): »Nach ständiger Rechtsprechung sind freie Mietzinsvereinbarungen nach Wegfall eines seinerzeit gegen sie gerichteten Verbotes dann zulässig, wenn das gesetzliche Verbot nur die Zeit des Vertragsabschlusses erfasste. Die Vertragsklausel, dass nach einem eventuellen Außerkrafttreten des MG der ortsübliche Mietzins zu errichten ist, ist deshalb nicht ungültig. Die Höhe des zu zahlenden Zinses musste, damit diese Vereinbarung dem Erfordernis des § 1094 ABGB entspricht, nicht unmittelbar bestimmt werden, vielmehr genügte es, dass der Vertrag hinreichende Anhaltspunkte liefert, die die Höhe des Zinses unter Heranziehung gesetzlicher Auslegungsregeln nach der Verkehrssitte und dispositiven Gesetzesnormen bestimmen, ohne dass es einer neuerlichen Willenseinigung der Vertragsparteien bedarf und ohne dass die Zinsfestsetzung dem freien Belieben eines Vertragsteiles überlassen bleibt. Es muss also ein angemessener Mietzins in Beziehung auf Vergleichsobjekte oder ein volkswirtschaftlich gerechtfertigter, ortsüblicher oder ein sonst gesetzlich zulässiger höchster Mietzins sein; seine objektive Bestimmbarkeit genügt demnach.«
* § 43, OGH **RS0070096** (`ECLI:AT:OGH0002:1983:RS0070096`, 5Ob584/83 (5Ob585/83; 5Ob586/83); 5Ob78/83; 3Ob624/83; 5Ob71/84; 5Ob578/85 (5Ob579/85); 5Ob80/85; 5Ob531/86; 5Ob132/86; 5Ob307/87; 7Ob560/87; 5Ob4/95; 2Ob542/95; 5Ob67/95; 5Ob40/99i; 5Ob7/01t; 5Ob101/03v; 8Ob143/06x; 5Ob131/14x; 5Ob194/14m; 5Ob74/24d; 2024-11-14): »Die Zulässigkeit einer vor dem 01.01.1982 in bezug auf Geschäftsräumlichkeiten geschlossenen Vereinbarung über die Höhe des Mietzinses ist nach dem bei Vertragsabschluß geltenden Recht zu beurteilen; ein nach dem 01.01.1982 gestelltes Erhöhungsbegehren des Vermieters, das auf eine in dieser Vereinbarung enthaltene Wertsicherungsklausel gestützt wird, kann allerdings - aber immer nur in dem den Ausgangspunkt der Erhöhung übersteigenden Teil - darauf geprüft werden, ob nun die Angemessenheitsgrenze überschritten wird. (Mehrheitsentscheidung!)«
* § 43, OGH **RS0008695** (`ECLI:AT:OGH0002:1986:RS0008695`, 8Ob628/85; 1Ob549/87; 5Ob99/87; 1Ob538/90; 8Ob545/90; 6Ob546/91; 4Ob517/92; 6Ob613/91; 5Ob138/92; 5Ob146/92; 3Ob523/94; 3Ob560/94; 3Ob176/94; 5Ob6/96; 5Ob12/96; 5Ob376/97y; 5Ob55/98v; 5Ob56/98s; 1Ob286/98k; 4Ob132/99m; 3Ob101/99w; 5Ob78/00g; 5Ob92/00s; 9Ob35/01i; 6Ob16/01y; 1Ob135/02p; 4Ob188/06k; 10Ob24/07p; 4Ob225/07b; 5Ob235/10k; 10Ob52/14s; 5Ob224/18d; 5Ob5/19z; 3Ob66/20g; 5Ob37/22k; 4Ob4/22z; 2022-04-22): »Aus § 43 Abs 1 MRG ergibt sich, dass auf Mietverträge als Dauersachverhalte ab Inkrafttreten dieses Gesetzes dessen Bestimmungen auch dann anzuwenden sind, wenn derartige Verträge vor dem Inkrafttreten dieses Gesetzes geschlossen wurden. Eine ausdrückliche Rückwirkungsanordnung in dem Sinn, dass vor Inkrafttreten des MRG endgültig und abschließend verwirklichte Sachverhalte nach den Vorschriften dieses Gesetzes zu beurteilen seien, ist dieser Gesetzesstelle nicht zu entnehmen.«
* § 43, OGH **RS0070464** (`ECLI:AT:OGH0002:1990:RS0070464`, 8Ob545/90; 8Ob531/93; 3Ob160/16z; 2016-11-23): »Auch wenn der Mietvertrag vor Inkrafttreten des MRG geschlossen wurde, sind nach dem Inkrafttreten des MRG verwirklichte Sachverhalte, wozu der Eintritt eines im Mietvertrag vereinbarten Auflösungsgrundes (hier: Verkauf des Bestandobjektes) zählt nach den Vorschriften des MRG zu beurteilen.«
* § 43, OGH **RS0069809** (`ECLI:AT:OGH0002:1984:RS0069809`, 7Ob540/84; 7Ob694/84; 1Ob645/87; 3Ob519/87; 3Ob537/87; 8Ob610/87; 4Ob595/87; 8Ob646/89; 8Ob520/90; 5Ob37/15z; 2015-08-25): »§ 10 MRG ist im Sinn des § 43 Abs 1 MRG auch auf solche Investitionen des Mieters anzuwenden, die innerhalb der zwanzigjährigen Frist, aber schon vor dem Inkrafttreten des MRG erfolgten. Die Bestimmung des § 10 MRG ist verfassungsrechtlich unbedenklich.«
* § 43, OGH **RS0034990** (`ECLI:AT:OGH0002:1999:RS0034990`, 5Ob111/99f; 5Ob131/14x; 2015-01-27): »Für die Rückforderung von Betriebskosten aus Perioden nach Inkrafttreten des Mietrechtsgesetzes gilt auch bei vor Inkrafttreten des Mietrechtsgesetzes geschlossenen Mietverträgen die Verjährungsbestimmung des § 27 Abs 3 MRG.«
* § 45, OGH **RS0133651** (`ECLI:AT:OGH0002:2021:RS0133651`, 5Ob67/21w; 6Ob240/22w; 5Ob144/25z; 2025-10-30): »§ 45 Abs 1 MRG räumt dem Vermieter ein Gestaltungsrecht ein, das ihn bei Vorliegen der sonstigen Voraussetzungen nach dieser Gesetzesstelle berechtigt, ein Begehren auf Anhebung immer dann zu stellen, wenn eine Valorisierung (deren Kundmachung mit Verordnung des Bundesministeriums für Justiz) zu einer Erhöhung der in § 45 Abs 1 MRG genannten Beträge führt, auch wenn im Mietvertrag keine Wertsicherung vereinbart wurde und bereits ein Erhaltungs‑ und Verbesserungsbeitrag aF eingehoben wird.«
* § 45, OGH **RS0128122** (`ECLI:AT:OGH0002:2012:RS0128122`, 5Ob66/12k; 6Ob240/22w; 2023-02-17): »Eine analoge Anwendung der Präklusionsregelungen der §§ 16 Abs 8 und 9 MRG bzw §§ 12a Abs 2, 45 Abs 1 und 2, 46 Abs 2 und 46a Abs 6 MRG bei einer vom Vermieter ohne jede gesetzliche oder vertragliche Grundlage vorgenommenen Anhebung des vertraglich vereinbarten Hauptmietzinses ist mangels Vorliegens einer planwidrigen Gesetzeslücke ausgeschlossen.«
* § 45, OGH **RS0069894** (`ECLI:AT:OGH0002:1985:RS0069894`, 5Ob37/85; 5Ob54/85; 5Ob75/85; 5Ob146/86; 5Ob142/86; 5Ob117/86; 5Ob53/89 (5Ob54/89); 5Ob2152/96y; 5Ob45/99z; 5Ob324/98b; 5Ob285/99v; 5Ob162/00k; 5Ob293/01a; 5Ob98/08k; 5Ob66/19w; 2019-09-24): »Aus der in § 45 Abs 1 Z 1 MRG enthaltenen Verweisung auf die Berechnungsvorschriften des § 16 Abs 2 bis 4 MRG folgt, dass sich gemäß § 16 Abs 3 Satz 1 MRG die Ausstattungskategorie nach § 16 Abs 2 MRG ausnahmslos nach dem Ausstattungszustand der Wohnung im Zeitpunkt des Abschlusses des Mietvertrages richtet; eine nach diesem Zeitpunkt auf Kosten des Mieters oder des Vermieters durchgeführte Kategorieanhebung hat hier - zum Unterschied von der Regelung beim Wohnungstausch (§ 13 Abs 3 Satz 2 MRG), beim Ermäßigungsbegehren des Hauptmieters (§ 44 Abs 2 Z 2 MRG) und beim Eintritt in einen bestehenden Mietvertrag über eine Wohnung (§ 46 Abs 2 MRG) - außer Betracht zu bleiben.«
* § 45, OGH **RS0129911** (`ECLI:AT:OGH0002:2014:RS0129911`, 5Ob159/14i; 2014-12-16): »§ 45 Abs 3 letzter Satz MRG ist so auszulegen, dass er nur tatsächlich vom Vermieter in den jeweiligen Verrechnungsjahren zu zahlende Beträge erfasst und nicht fiktive Absetzbeträge. Dieses Verständnis schließt auch eine willkürliche Festsetzung einer Amortisationszeit durch den Vermieter aus.«
* § 46, OGH **RS0048293** (`ECLI:AT:OGH0002:1995:RS0048293`, 2Ob546/95; 5Ob124/02z; 5Ob302/02a; 5Ob176/06b; 2Ob63/08s; 5Ob174/12t; 1Ob129/14y; 3Ob245/18b; 1Ob96/25m; 2025-09-30): »Der Vermieter kann eine Erhöhung des Hauptmietzinses nach § 46 Abs 2 MRG innerhalb der dreijährigen Verjährungsfrist auch rückwirkend geltend machen, sofern nicht aus den besonderen Umständen des Einzelfalles ein konkludenter Verzicht anzunehmen ist.«
* § 46, OGH **RS0116940** (`ECLI:AT:OGH0002:2002:RS0116940`, 5Ob124/02z; 5Ob302/02a; 5Ob174/12t; 1Ob129/14y; 1Ob53/15y; 1Ob96/25m; 2025-09-30): »Die Einfügung des § 46b MRG hat nichts an den materiellen Anspruchsvoraussetzungen des Anhebungsrechts des Vermieters, insbesondere der Möglichkeit einer rückwirkenden Geltendmachung geändert. Der Anhebungsanspruch des Vermieters entsteht schon durch den Eintritt in den Mietvertrag. Die Regelung des § 46b MRG ist bloß eine Vorschrift über die Fälligstellung der Forderung des Vermieters.«
* § 46, OGH **RS0070651** (`ECLI:AT:OGH0002:1987:RS0070651`, 4Ob518/87; 4Ob204/11w; 5Ob8/24y; 2024-04-16): »Grundsätzlich sollten die Mietzinse für "Altverträge" - also vor dem Inkrafttreten des MRG geschlossene Verträge - unverändert bleiben; dies gilt bezüglich des Hauptmietzinses auch beim Eintritt von Angehörigen in Altverträge. Eine Ausnahme besteht lediglich dann, wenn in den Mietverträgen nur Angehörige eintreten, die nicht zum engsten Familienkern (§ 46 Abs 1 MRG) zählen, oder wenn zwar ursprünglich Angehörige im Sinne des § 46 Abs 1 MRG gemeinsam mit anderen Angehörigen in den Mietvertrag eingetreten, später aber durch Verlassen der Wohnung oder durch Erreichung der Großjährigkeit weggefallen sind. Nur in diesem Sonderfall kann der Vermieter nach § 46 Abs 2 MRG eine Anhebung des Zinses verlangen.«
* § 46, OGH **RS0128122** (`ECLI:AT:OGH0002:2012:RS0128122`, 5Ob66/12k; 6Ob240/22w; 2023-02-17): »Eine analoge Anwendung der Präklusionsregelungen der §§ 16 Abs 8 und 9 MRG bzw §§ 12a Abs 2, 45 Abs 1 und 2, 46 Abs 2 und 46a Abs 6 MRG bei einer vom Vermieter ohne jede gesetzliche oder vertragliche Grundlage vorgenommenen Anhebung des vertraglich vereinbarten Hauptmietzinses ist mangels Vorliegens einer planwidrigen Gesetzeslücke ausgeschlossen.«
* § 46, OGH **RS0128661** (`ECLI:AT:OGH0002:2013:RS0128661`, 5Ob174/12t; 5Ob66/19w; 2019-09-24): »§ 46 Abs 2 MRG normiert die Voraussetzungen und die maximale Erhöhung („bis zu dem ... Betrag“) als gesetzliche Grundlage des Erhöhungsanspruchs des Vermieters. Zur Effektuierung dieses Rechts bedarf es nach der ausdrücklichen Anordnung des durch das 3. WÄG BGBl 1993/800 eingefügten § 46b MRG einer schriftlichen Aufforderung (Anhebungsbegehren), die die Höhe des angehobenen Hauptmietzinses und dessen Berechnung zu enthalten hat. Dieses leistungsbestimmende und insoweit den Mietvertrag ändernde Gestaltungsrecht kommt als Folge der Vertragsübernahme auf Vermieterseite demjenigen zu, der zu diesem Zeitpunkt die Rechtsposition des Mietzinsgläubigers innehat.«
* § 46, OGH **RS0069894** (`ECLI:AT:OGH0002:1985:RS0069894`, 5Ob37/85; 5Ob54/85; 5Ob75/85; 5Ob146/86; 5Ob142/86; 5Ob117/86; 5Ob53/89 (5Ob54/89); 5Ob2152/96y; 5Ob45/99z; 5Ob324/98b; 5Ob285/99v; 5Ob162/00k; 5Ob293/01a; 5Ob98/08k; 5Ob66/19w; 2019-09-24): »Aus der in § 45 Abs 1 Z 1 MRG enthaltenen Verweisung auf die Berechnungsvorschriften des § 16 Abs 2 bis 4 MRG folgt, dass sich gemäß § 16 Abs 3 Satz 1 MRG die Ausstattungskategorie nach § 16 Abs 2 MRG ausnahmslos nach dem Ausstattungszustand der Wohnung im Zeitpunkt des Abschlusses des Mietvertrages richtet; eine nach diesem Zeitpunkt auf Kosten des Mieters oder des Vermieters durchgeführte Kategorieanhebung hat hier - zum Unterschied von der Regelung beim Wohnungstausch (§ 13 Abs 3 Satz 2 MRG), beim Ermäßigungsbegehren des Hauptmieters (§ 44 Abs 2 Z 2 MRG) und beim Eintritt in einen bestehenden Mietvertrag über eine Wohnung (§ 46 Abs 2 MRG) - außer Betracht zu bleiben.«
* § 46, OGH **RS0127787** (`ECLI:AT:OGH0002:2012:RS0127787`, 3Ob53/12h; 5Ob176/17v; 2018-02-13): »Es entspricht herrschender Ansicht, dass das in § 46 Abs 2 MRG vorgesehene Recht des Vermieters zur Anhebung des Hauptmietzinses nur bei einem Eintritt aufgrund des Gesetzes, nicht aber bei einem vertraglichen Weitergaberecht zum Tragen kommt (so schon 7 Ob 688/84).«
* § 46a, OGH **RS0108984** (`ECLI:AT:OGH0002:1997:RS0108984`, 5Ob432/97h; 1Ob226/98m; 5Ob320/98i; 5Ob35/02m; 5Ob76/02s; 5Ob21/04f; 5Ob244/04z; 6Ob122/05t; 5Ob257/07s; 5Ob236/09f; 1Ob73/10g; 5Ob222/12a; 5Ob196/13d; 5Ob155/18g; 5Ob156/25i; 2025-10-30): »Bei einer Personengesellschaft ist der eine Mietzinsanhebung rechtfertigende Tatbestand des § 12a Abs 3 MRG (§ 46a Abs 4 Z 1 MRG) in der Regel nur dann erfüllt, wenn sich die Anteile der persönlich haftenden Gesellschafter um mehr als 50 Prozent geändert haben.«
* § 46a, OGH **RS0125427** (`ECLI:AT:OGH0002:2009:RS0125427`, 1Ob137/09t; 5Ob34/19i; 5Ob47/24h; 5Ob147/24i; 2024-10-08): »Die Präklusionsbestimmung des § 12a Abs 2 MRG und die in § 12a Abs 1 MRG geregelte Anzeigepflicht gelten analog«, nämlich für die Fünfzehntel-Anhebung nach § 46a Abs 2 MRG.
* § 46a, OGH **RS0116304** (`ECLI:AT:OGH0002:2002:RS0116304`, 5Ob199/01b; 5Ob9/02p; 5Ob291/05p; 5Ob124/07g; 5Ob47/24h; 5Ob78/24t; 5Ob147/24i; 2024-10-08): »Die Mietzinsanhebungsmöglichkeit nach § 46a Abs 2 MRG besteht nur dann, wenn es durch den Tod eines Geschäftsraummieters zur Gesamtrechtsnachfolge in dessen Mietrechte kommt.«
* § 46a, OGH **RS0105708** (`ECLI:AT:OGH0002:1996:RS0105708`, 5Ob2307/96t; 5Ob2424/96y; 5Ob2425/96w; 5Ob1/96; 5Ob291/05p; 5Ob124/07g; 5Ob146/18h; 5Ob47/24h; 5Ob78/24t; 5Ob147/24i; 2024-10-08): »Mit dem Tod verwirklicht sich der maßgebliche Sachverhalt endgültig und abschließend. Wann die Einantwortungsurkunde in Rechtskraft erwächst, ist für § 46 a Abs 2 MRG nicht maßgeblich, weil diese tatbestandsmäßig an den Übergang der Mietrechte vom ruhenden Nachlass auf den Erben nicht anknüpft, sondern lediglich den Tod des Geschäftsraummieters voraussetzt.«
* § 46a, OGH **RS0128122** (`ECLI:AT:OGH0002:2012:RS0128122`, 5Ob66/12k; 6Ob240/22w; 2023-02-17): »Eine analoge Anwendung der Präklusionsregelungen der §§ 16 Abs 8 und 9 MRG bzw §§ 12a Abs 2, 45 Abs 1 und 2, 46 Abs 2 und 46a Abs 6 MRG bei einer vom Vermieter ohne jede gesetzliche oder vertragliche Grundlage vorgenommenen Anhebung des vertraglich vereinbarten Hauptmietzinses ist mangels Vorliegens einer planwidrigen Gesetzeslücke ausgeschlossen.«
* § 46b, OGH **RS0116940** (`ECLI:AT:OGH0002:2002:RS0116940`, 5Ob124/02z; 5Ob302/02a; 5Ob174/12t; 1Ob129/14y; 1Ob53/15y; 1Ob96/25m; 2025-09-30): »Die Einfügung des § 46b MRG hat nichts an den materiellen Anspruchsvoraussetzungen des Anhebungsrechts des Vermieters, insbesondere der Möglichkeit einer rückwirkenden Geltendmachung geändert. Der Anhebungsanspruch des Vermieters entsteht schon durch den Eintritt in den Mietvertrag. Die Regelung des § 46b MRG ist bloß eine Vorschrift über die Fälligstellung der Forderung des Vermieters.«
* § 46b, OGH **RS0128661** (`ECLI:AT:OGH0002:2013:RS0128661`, 5Ob174/12t; 5Ob66/19w; 2019-09-24): »§ 46 Abs 2 MRG normiert die Voraussetzungen und die maximale Erhöhung („bis zu dem ... Betrag“) als gesetzliche Grundlage des Erhöhungsanspruchs des Vermieters. Zur Effektuierung dieses Rechts bedarf es nach der ausdrücklichen Anordnung des durch das 3. WÄG BGBl 1993/800 eingefügten § 46b MRG einer schriftlichen Aufforderung (Anhebungsbegehren), die die Höhe des angehobenen Hauptmietzinses und dessen Berechnung zu enthalten hat. Dieses leistungsbestimmende und insoweit den Mietvertrag ändernde Gestaltungsrecht kommt als Folge der Vertragsübernahme auf Vermieterseite demjenigen zu, der zu diesem Zeitpunkt die Rechtsposition des Mietzinsgläubigers innehat.«
* § 46b, OGH **RS0117695** (`ECLI:AT:OGH0002:2003:RS0117695`, 5Ob302/02a; 1Ob129/14y; 2014-07-24): »Aus dem in § 46b MRG verwendeten Begriff "sein Anhebungsbegehren" ist abzuleiten, dass der Gesetzgeber nur ein einziges Anhebungsbegehren im Auge hatte, wenn nicht ein Fall schrittweiser Anhebung nach § 46a Abs 2 bis 4 MRG vorliegt. Im Anhebungsbegehren liegt ein den Mietvertrag änderndes Gestaltungsrecht des Vermieters. Durch die Ausübung dieses Rechtes wird jedenfalls die Höhe des begehrten Mietzinses festgesetzt.«
* § 46b, OGH **RS0125006** (`ECLI:AT:OGH0002:2009:RS0125006`, 5Ob7/09d; 2009-07-07): »Das fristwidrige Anhebungsbegehren wird nach Zugang und Ablauf der gesetzlich vorgesehenen Frist zum folgenden Zinstermin (doch) wirksam und verkürzt so die Laufzeit der Anhebung im ersten Kalenderjahr, während es im Übrigen bei den Anhebungsschritten pro (vollem) Kalenderjahr zu bleiben hat.«
* § 46b, OGH **RS0115879** (`ECLI:AT:OGH0002:2001:RS0115879`, 2Ob52/01p; 2001-10-18): »Ist die Gesamtfläche des Bestandobjektes nicht strittig und die jährliche Erhöhung des Hauptmietzinses im Rahmen einer "Fünfzehntelanhebung" jeweils gleich, dann ist die Angabe von Größe und Art der Berechnung in den Anhebungsschreiben der Folgejahre nicht unbedingt erforderlich, um die jeweils laufenden Mietzinserhöhungen zu bewirken.«
* § 46c, OGH **RS0131441** (`ECLI:AT:OGH0002:2017:RS0131441`, 5Ob18/17h; 2017-05-04): »Ein Befristungsabschlag ist bei einem (teilweise) nach § 46c MRG zu beurteilenden Mietvertrag jedenfalls für die außerhalb des 20jährigen Zeitraums liegende Restlaufzeit vorzunehmen.«
* § 46c, OGH **RS0112674** (`ECLI:AT:OGH0002:1999:RS0112674`, 5Ob310/99w; 5Ob293/01a; 5Ob8/06x; 2006-04-04): »Eine Standardanhebung kommt begrifflich nur bei Wohnungen in Betracht. Die Umwandlung eines Geschäftslokals in eine Wohnung der Ausstattungskategorie A vermag den Belohnungstatbestand des § 46c MRG nicht zu verwirklichen, ohne dass es darauf ankäme, ob vor der Umwidmung in ein Geschäftslokal dieselben Räumlichkeiten als Wohnungen der Ausstattungskategorie D gewidmet gewesen wären.«
* § 46c, OGH **RS0110763** (`ECLI:AT:OGH0002:1998:RS0110763`, 5Ob245/98k; 5Ob293/01a; 2001-12-18): »Die "Arbeiten zur Standardanhebung", die vor dem 1. 10. 1993 begonnen haben müssen, um den Belohnungstatbestand des § 46c MRG zu erfüllen, sind Arbeiten, die den Mietgegenstand in der Weise umgestalten, daß eine gesetzlich festgelegte höhere Ausstattungskategorie erreicht wird. Genau diese Arbeiten müssen "tatsächlich" vor dem 1. 10. 1993 begonnen worden sein, um im Fall einer Neuvermietung "ausnahmsweise" vom Richtwertmietzins abrücken zu können. Das Wort "zur" Standardanhebung dient der Einschränkung des Begriffs der belohnungsrelevanten Arbeiten auf standardanhebende Maßnahmen und soll nicht etwa ausdrücken, daß schon eine vor dem 1. 10. 1993 in Angriff genommene Generalsanierung des Hauses den Belohnungstatbestand des § 46c MRG herstellen kann, wenn in ihrem Zug - später einmal - auch standardanhebende Investitionen in einzelne Wohnungen anfallen.«
* § 46c, OGH **RS0110764** (`ECLI:AT:OGH0002:1998:RS0110764`, 5Ob245/98k; 1998-10-13): »Die Beweislast für die Erfüllung des Belohnungstatbestandes des § 46c MRG trägt der Vermieter.«

**Einordnung:** RS0008695 und RS0070464 (§ 43 Abs 1 als Dauersachverhalt, keine echte Rückwirkung) stützen den Baustein `auchVorherBegruendet`. RS0070096 (Wertsicherung in alten Geschäftsraumverträgen) und RS0067979 stützen § 43 Abs 2. RS0128661 und RS0116940 (§ 46b regelt die Fälligstellung, das Anhebungsrecht entsteht mit dem Eintritt) sind in `wirkung46b` nicht als eigener Satz modelliert. RS0105708 (Todestag als maßgeblicher Zeitpunkt) liegt der Anknüpfung von § 46a Abs 2 an das Todesdatum zugrunde. RS0125427 (Präklusion des § 12a Abs 2 analog für die Fünfzehntel-Anhebung) und RS0125006 (fristwidriges Begehren wirkt zum folgenden Zinstermin) sind nur im Text festgehalten.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 46a Abs 4 nennt drei Voraussetzungen in Z 1 bis 3; ob sie kumulativ gelten oder Z 2 und 3 alternativ, sagt der Satzbau nicht eindeutig. Das Modell liest Z 1 und (Z 2 oder Z 3) (`abs4_grenzen`); die Lesart ist Annahme.
* **§ 45 Abs 2 gegen die Voraussetzung des Abs 1 (offen).** Abs 2 erlaubt die Anhebung „abweichend von Abs. 1“ nur auf zwei Drittel des zulässigen Betrags. Lesart: Abs 2 ersetzt den ganzen Abs 1, auch die
  Voraussetzung, dass der bisherige Zins unter dem Betrag liegt. Gegenlesart: „nur“ begrenzt nur das Ziel der Anhebung, die Voraussetzung des Abs 1 bleibt. Die Lesarten gehen auseinander, wenn der bisherige Zins unter zwei
  Dritteln des zulässigen Betrags, aber nicht unter dem Betrag der Kategorie A liegt; dort gibt `anhebung45Geschaeft` `.offenAbs1Voraussetzung` (`abs2_voraussetzung_abs1_offen` im Modul der Allaussagen). Kein Rechtssatz dazu gelesen.
* § 46b Satz 3 rundet Beträge, die einen halben Cent nicht übersteigen, ab (`runde_abweichung`). Das gilt nur für die Berechnung nach den §§ 46 und 46a. Die Abrundung in `Mietzins.monatsbetrag` ist dagegen eine Modellkonvention ohne eigene Rechtsgrundlage im Text und betrifft Beträge nach § 16; beide Rechnungen werden hier nicht zusammengeführt (`runde` und `angehobenerMonatszins` sind mit keinem Anhebungsergebnis verbunden).
* § 45 Abs 3 Satz 2 spricht von »diesem Zeitpunkt«; das Modell liest den Zinstermin, zu dem die Anhebung begehrt wird (`hauptstueck_ab_begehren_grenzen`). Die Fristen nach § 45 Abs 1 Satz 4, § 46 Abs 2 Satz 6 und § 46a Abs 6 Satz 2 rechnet das Modell in Kalendertagen ab dem Begehren, mit derselben Funktion wie § 16 Abs 8 (`Mietzins.geltendmachungRechtzeitig`, `ueberpruefung_nach_anhebung_grenzen`); dort stehen auch die Annahmen zu freien Endtagen, Befristung und Hemmung.
* § 46b Satz 1 spricht vom Anhebungsbegehren; ein nicht schriftliches Begehren ist kein Begehren im Sinn des Satzes, das Modell gibt dann `.ungeregelt`. Die schrittweise Anhebung nach § 46a Abs 5 ist von der Ausnahme »Abs 2 bis 4« nicht erfasst.

## Verhältnis zu den Übergangsbestimmungen von 1993

Art. 2 MRG aus BGBl. Nr. 800/1993 (`NOR12160290`) enthält eigene Übergangsbestimmungen für frühere Verträge, unter anderem dazu, welche Mietzinsvereinbarungen wirksam bleiben (Z 5). Er steht in `MRG.Uebergang1993`; dieses Modul verbindet beide nicht.

## Befunde

* **Altverträge (§ 43; `altvertrag_grenzen`, `bisheriges_recht_grenzen`):** Das I. Hauptstück gilt auch für frühere Verträge; eine nach dem damaligen Recht unwirksame Mietzinsvereinbarung bleibt unwirksam.
* **Anhebung (§ 45; `anhebung45_grenzen`, `begehren_rechtzeitig_grenzen`, `betraege_ab2023_ordnung`, `betraege_ab2026_ordnung`):** Anhebung nur bei Verträgen vor dem 1. März 1994, mit Beträgen je Kategorie; Begehren spätestens einen Monat vor dem Zinstermin.
* **Eintritt (§ 46; `zins46_beispiele`, `alte_fassung_grenzen`):** Anhebung nur bei Eintritt von Personen außerhalb des engsten Familienkreises.
* **Geschäftsräume (§ 46a; `fuenfzehntel_monoton_und_gedeckelt`, `abs4_grenzen`, `pacht_und_veraeusserung_grenzen`):** Schrittweise Anhebung in Fünfzehnteln, nie über den angemessenen Betrag.
* **Aufforderung und Rundung (§ 46b; `wirkung46b_beispiele`, `runde_grenzen`):** Schriftliches Begehren; halbe Cent werden abgerundet.
* **Belohnung (§ 46c; `belohnung_grenzen`, `zwanzig_jahre_grenzen`):** Zwanzigjahresfrist ab Abschluss der Arbeiten.

**Annahmen:** Alle Tage sind Eingaben ohne Voreinstellung. Beträge sind in Cent je Quadratmeter geführt und als Parameter gesetzt, weil sie valorisiert werden (§ 16 Abs 6): `betraegeAb2026` ab 1. April 2026, `betraegeAb2023` als früherer Stand. Nach § 16 Abs 6 ändern sie sich jeweils am 1. April, das nächste Mal am 1. April 2027. Zulässigkeit nach bisherigem Recht, Brauchbarkeit der Wohnung und Zustand sind Eingaben bzw. `Wertung`.

## Nicht modelliert

* @nicht-modelliert p45/abs3/satz3: Absetzbarkeit von Beträgen in der Hauptmietzinsabrechnung (§ 20); Abrechnung ist nicht modelliert; nur zitiert.
* @nicht-modelliert p46a/abs6/satz1: Sinngemäße Anwendung von § 12a Abs. 7 (Verweis auf eine Regel außerhalb des Pakets); nur zitiert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 43, 45, 46, 46a, 46b, 46c MRG (Altverträge: Anhebung, Eintritt, Geschäftsräume, Aufforderung, Belohnung), OGH RS0008695, RS0128661, RS0125427, RS0110764 u. a. | `altvertrag_grenzen`, `bisheriges_recht_grenzen`, `anhebung45_grenzen`, `anhebung45_geschaeft_grenzen`, `begehren_rechtzeitig_grenzen`, `betraege_ab2023_ordnung`, `betraege_ab2026_ordnung`, `zins46_beispiele`, `alte_fassung_grenzen`

namespace AustrianLawLean.MRG.BestimmungenBestehendeMietvertraege

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ABGB.UebergangAnknuepfung (Anwendung vor nach)
open AustrianLawLean.MRG.Ausserkrafttreten (inkraft auchVorherBegruendet neuWennNach)
open AustrianLawLean.MRG.Mietzins (Kategorie Mietende geltendmachungRechtzeitig)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)

/-- Der 1. März 1994: Stichtag des 3. Wohnrechtsänderungsgesetzes in den §§ 45 bis 46c (»vor dem 1. März 1994« heißt streng davor). -/
def maerz1994 : Datum := ⟨1994, 3, 1⟩

/-! ## § 43: Altverträge und Mietzinsvereinbarungen -/

/-- § 43 Abs 1 MRG:
    @key p43/abs1
    Das I. Hauptstück gilt auch für Mietverträge, die vor dem Inkrafttreten (1. Jänner 1982, § 58 Abs 1) geschlossen worden sind, „insoweit im folgenden
    nichts anderes bestimmt ist“ (`abweichend`: eine abweichende Bestimmung greift, dann entscheidet sie). Der Baustein ist `auchVorherBegruendet`. -/
def hauptstueckIFuerAltvertraege (abschluss tag : Datum) (abweichend : Bool) : Anwendung :=
  auchVorherBegruendet inkraft abschluss tag abweichend

/-- § 43 Abs 2 MRG:
    @key p43/abs2
    Ist eine vor dem Inkrafttreten geschlossene Vereinbarung über die Höhe des Mietzinses nach den bisherigen Vorschriften rechtsunwirksam, so sind
    diesbezüglich die bisherigen Vorschriften weiter anzuwenden. `ja`: Die bisherigen Vorschriften sind weiter anzuwenden; `nein`: Abs 2 ordnet es nicht an
    (Vereinbarung nicht vor dem Inkrafttreten geschlossen oder nach bisherigem Recht nicht unwirksam); `offen`: Ob die Vereinbarung nach bisherigem
    Recht unwirksam war, ist offen. -/
def bisherigesRechtBeiUnwirksamkeit (abschluss : Datum) (nachBisherigemRechtUnwirksam : Wertung) : Wertung :=
  if vor abschluss inkraft then nachBisherigemRechtUnwirksam else nein

/-- **Befund (§ 43 Abs 1):** Ein Mietvertrag vom 31. Dezember 1981 ist ab 1. Jänner 1982 vom I. Hauptstück erfasst, einer vom 1. Jänner 1982 nicht
    „auch“ (er gilt ohnehin); mit abweichender Bestimmung entscheidet diese. -/
theorem altvertrag_grenzen :
    hauptstueckIFuerAltvertraege ⟨1981, 12, 31⟩ ⟨1982, 1, 1⟩ false = .neu ∧
    hauptstueckIFuerAltvertraege ⟨1982, 1, 1⟩ ⟨1982, 1, 1⟩ false = .ungeregelt ∧
    hauptstueckIFuerAltvertraege ⟨1981, 12, 31⟩ ⟨1982, 1, 1⟩ true = .ungeregelt := by
  decide

/-- **Befund (§ 43 Abs 2):** Die bisherigen Vorschriften gelten weiter, wenn die Vereinbarung vor dem 1. Jänner 1982 geschlossen und nach bisherigem Recht
    unwirksam war; am 1. Jänner 1982 geschlossene Vereinbarungen fallen nicht unter Abs 2; bleibt die frühere Unwirksamkeit offen, bleibt das Ergebnis offen. -/
theorem bisheriges_recht_grenzen :
    bisherigesRechtBeiUnwirksamkeit ⟨1981, 12, 31⟩ ja = ja ∧ bisherigesRechtBeiUnwirksamkeit ⟨1981, 12, 31⟩ nein = nein ∧
    bisherigesRechtBeiUnwirksamkeit ⟨1981, 12, 31⟩ offen = offen ∧ bisherigesRechtBeiUnwirksamkeit ⟨1982, 1, 1⟩ ja = nein := by
  decide

/-! ## § 45: Anhebung des Hauptmietzinses bei Altverträgen -/

/-- Die Beträge des § 45 in Cent je Quadratmeter der Nutzfläche und Monat (Abs 1 Satz 1 und Abs 2 Satz 1). Sie „valorisieren sich“ (Abs 1 Satz 2, Abs 2 Satz 2;
    § 16 Abs 6), deshalb ein Parameter und nicht fest im Code; die Zahlen des Gesetzestextes stehen in `grundbetraege`. -/
structure Satz45 where
  /-- Wohnung der Ausstattungskategorie A oder Geschäftsräumlichkeit (Abs 1: 1,75 Euro). -/
  a : Nat
  /-- Wohnung der Ausstattungskategorie B (Abs 1: 1,32 Euro). -/
  b : Nat
  /-- Wohnung der Ausstattungskategorie C oder D in brauchbarem Zustand (Abs 1: 0,88 Euro). -/
  c : Nat
  /-- Wohnung der Ausstattungskategorie D in nicht brauchbarem Zustand (Abs 1: 0,66 Euro). -/
  d : Nat
  /-- Schwelle für Geschäftsräumlichkeiten in Abs 2 (2,64 Euro) und Höchstbetrag in § 46 Abs 2. -/
  schwelle : Nat
  deriving DecidableEq, Repr

/-- § 45 Abs 1 Satz 1 und Abs 2 Satz 1 MRG: die Beträge des geltenden Gesetzestextes (vor Valorisierung): 1,75, 1,32, 0,88, 0,66 und 2,64 Euro. -/
def grundbetraege : Satz45 := ⟨175, 132, 88, 66, 264⟩

/-- § 45 Abs 3 Satz 4 MRG (Anmerkungen 1 bis 5 des RIS):
    @key p45/abs3/satz4
    Die valorisierten Beträge ab 1. Juli 2023: 2,96 Euro (Anm. 1), 2,23 Euro (Anm. 2), 1,49 Euro (Anm. 3), 1,12 Euro (Anm. 4) und 4,47 Euro (Anm. 5, die
    Schwelle von 2,64 Euro). Früherer Stand, bis 31. März 2026; seither `betraegeAb2026`. -/
def betraegeAb2023 : Satz45 := ⟨296, 223, 149, 112, 447⟩

/-- Die valorisierten Beträge ab 1. April 2026: 2,99 Euro (Kategorie A und Geschäftsräumlichkeit), 2,25 Euro, 1,50 Euro, 1,13 Euro und 4,51 Euro (Schwelle). Quelle ist nicht der RIS-Text von § 45, sondern die
    Verlautbarung der Statistik Austria ‚Valorisierung nach dem Richtwertgesetz und dem Mietrechtsgesetz‘ (§ 5 Abs 2 RichtWG, § 16 Abs 6 MRG), https://www.statistik.at/fileadmin/pages/2114/VOe_Richtwerte_Kategoriemieten_20260401.pdf,
    abgerufen am 22. Dezember 2026. -/
def betraegeAb2026 : Satz45 := ⟨299, 225, 150, 113, 451⟩

/-- Der Betrag, auf den der Vermieter nach Abs 1 anheben kann: nach Mietgegenstand (Geschäftsräumlichkeit oder Kategorie A: `a`; B: `b`; C oder D in
    brauchbarem Zustand: `c`; D in nicht brauchbarem Zustand: `d`). -/
def Satz45.betrag (s : Satz45) (geschaeftsraum : Bool) (k : Kategorie) (brauchbar : Bool) : Nat :=
  if geschaeftsraum then s.a
  else match k with
    | .a => s.a
    | .b => s.b
    | .c => s.c
    | .d => if brauchbar then s.c else s.d

/-- Ausgang einer Anhebung nach § 45. -/
inductive Anhebung45 where
  /-- Abs 1: Anhebung auf diesen Betrag in Cent je Quadratmeter und Monat. -/
  | auf (betrag : Nat)
  /-- Abs 2: Anhebung nur auf zwei Drittel des nach § 16 Abs 1 und 9 zulässigen Betrags (in Cent je Quadratmeter und Monat). -/
  | aufZweiDrittelVon (zulaessig : Nat)
  /-- Abs 1 Satz 3 (und Abs 2 Satz 3): Abbruchbewilligung oder Abbruchauftrag; die Anhebung ist unzulässig. -/
  | abbruchHindert
  /-- Der bisherige Hauptmietzins liegt nicht unter dem anzuwendenden Betrag. -/
  | bisherNichtNiedriger
  /-- Der Hauptmietvertrag wurde nicht vor dem 1. März 1994 geschlossen: Abs 1 und 2 ordnen nichts an. -/
  | nichtErfasst
  /-- Abs 2: Der bisherige Zins liegt unter zwei Dritteln des zulässigen Betrags, aber nicht unter dem Betrag des Abs 1; ob Abs 2 diese Voraussetzung ersetzt, ist offen. -/
  | offenAbs1Voraussetzung
  deriving DecidableEq, Repr

/-- § 45 Abs 1 Satz 1 und 3 MRG:
    @key p45/abs1/satz1
    @key p45/abs1/satz2
    @key p45/abs1/satz3
    Ein vor dem 1. März 1994 geschlossener Hauptmietvertrag: Liegt der bisherige Hauptmietzins (`bisher`, Cent je Quadratmeter und Monat) unter dem
    Betrag der Tabelle (`Satz45.betrag`, valorisiert nach Satz 2), kann der Vermieter darauf anheben (`.auf`). Satz 3: Eine Abbruchbewilligung oder ein
    Abbruchauftrag der Baubehörde für das Gebäude (`abbruch`) schließt die Anhebung aus. Sind beide Hindernisse gegeben, steht der Abbruch voran (beide
    schließen die Anhebung aus). -/
def anhebung45 (s : Satz45) (abschluss : Datum) (geschaeftsraum : Bool) (k : Kategorie) (brauchbar : Bool) (bisher : Nat) (abbruch : Bool) : Anhebung45 :=
  if !(vor abschluss maerz1994) then .nichtErfasst
  else if abbruch then .abbruchHindert
  else if bisher < s.betrag geschaeftsraum k brauchbar then .auf (s.betrag geschaeftsraum k brauchbar)
  else .bisherNichtNiedriger

/-- § 45 Abs 2 Satz 1 und 3 MRG:
    @key p45/abs2/satz1
    @key p45/abs2/satz2
    @key p45/abs2/satz3
    Ist bei einer Geschäftsräumlichkeit der nach § 16 Abs 1 und 9 zulässige Hauptmietzins (`zulaessig`) niedriger als die (valorisierte) Schwelle von
    2,64 Euro (`Satz45.schwelle`), kann der Vermieter „abweichend von Abs. 1“ nur auf zwei Drittel des zulässigen Betrags anheben. Satz 3: Der letzte Satz des
    Abs 1 (Abbruch) gilt entsprechend. Ist der zulässige Betrag nicht niedriger als die Schwelle, bleibt es bei Abs 1 (`anhebung45`).
    Liegt der bisherige Zins unter zwei Dritteln, aber nicht unter dem Betrag der Kategorie A, ist der Ausgang offen: **Lesart** (Abs 2 ersetzt auch die Voraussetzung des Abs 1) gibt die Anhebung, die **Gegenlesart**
    („nur“ begrenzt nur das Ziel) gibt sie nicht (`.offenAbs1Voraussetzung`). -/
def anhebung45Geschaeft (s : Satz45) (abschluss : Datum) (zulaessig bisher : Nat) (abbruch : Bool) : Anhebung45 :=
  if !(vor abschluss maerz1994) then .nichtErfasst
  else if abbruch then .abbruchHindert
  else if zulaessig < s.schwelle then
    (if 3 * bisher < 2 * zulaessig then
      (if bisher < s.a then .aufZweiDrittelVon zulaessig else .offenAbs1Voraussetzung)
    else .bisherNichtNiedriger)
  else if bisher < s.a then .auf s.a else .bisherNichtNiedriger

/-- § 45 Abs 3 Satz 1 MRG:
    @key p45/abs3/satz1
    Der Vermieter hat das Anhebungsbegehren dem Hauptmieter „spätestens einen Monat vor dem Zinstermin“ schriftlich bekannt zu geben: Das Begehren
    ist rechtzeitig, wenn es schriftlich ist und der Zugang einen Monat vor dem Zinstermin liegt oder früher (Monatsfrist mit `Datum.plusMonate`, fehlt der Tag
    im Zielmonat, gilt der letzte Tag des Monats). -/
def begehrenRechtzeitig (schriftlich : Bool) (zugang zinstermin : Datum) : Bool :=
  schriftlich && Datum.le (Datum.plusMonate zugang 1) zinstermin

/-- Der Beginn der Fristen nach § 45 Abs 1 Satz 4, § 46 Abs 2 Satz 6 und § 46a Abs 6 Satz 2: Die Fristen laufen »ab dem Anhebungsbegehren« (bei § 46a Abs 6 ab dem jeweiligen Begehren). Auch § 49e Abs 5 baut darauf auf. -/
def fristbeginnAnhebung (begehren : Datum) : Datum := begehren

/-- § 45 Abs 1 Satz 4, § 46 Abs 2 Satz 6 und § 46a Abs 6 Satz 2 MRG:
    @key p45/abs1/satz4
    @key p46/abs2/satz6
    @key p46a/abs6/satz2
    Eine sich aus der Anhebung ergebende Unwirksamkeit des Hauptmietzinses ist innerhalb der in § 16 Abs 8 genannten Fristen ab dem Anhebungsbegehren (bei § 46a Abs 6: dem jeweiligen Begehren) gerichtlich geltend zu machen. Das Modell wendet `Mietzins.geltendmachungRechtzeitig` mit dem Begehren als Fristbeginn an; `befristet`, `ende` und `hemmungBehauptet` wie dort. -/
def ueberpruefungNachAnhebung (k : Fristkalender) (befristet : Option Bool) (begehren : Datum) (ende : Mietende) (antrag : Datum)
    (hemmungBehauptet : Bool) : Wertung :=
  geltendmachungRechtzeitig k befristet (fristbeginnAnhebung begehren) ende antrag hemmungBehauptet

/-- Die Bereiche des Mietgegenstands für § 45 Abs 3 Satz 2. -/
inductive Bereich where
  /-- Die Mietzinsbildung nach § 16 Abs 2 bis 7 und 10 und die Richtwerte nach dem Richtwertgesetz. -/
  | mietzinsbildungUndRichtwerte
  /-- Die übrigen Bestimmungen des I. Hauptstücks. -/
  | uebrigesHauptstueckI
  deriving DecidableEq, Repr

/-- § 45 Abs 3 Satz 2 MRG:
    @key p45/abs3/satz2
    Begehrt der Vermieter die Anhebung für einen in § 1 Abs 4 Z 1 genannten Mietgegenstand (`imBereichP1Abs4Z1`), gelten für die Mietgegenstände des Hauses ab »diesem Zeitpunkt« die Bestimmungen des I. Hauptstücks mit Ausnahme der Mietzinsbildung und der Richtwerte. Lesart: »dieser Zeitpunkt« ist der Zinstermin, zu dem die Anhebung begehrt wird (Satz 1); `ja`: gilt, `nein`: gilt nicht (die Ausnahme), `offen`: Satz 2 sagt nichts. -/
def hauptstueckIAbBegehren (imBereichP1Abs4Z1 : Bool) (zinstermin tag : Datum) (b : Bereich) : Wertung :=
  if imBereichP1Abs4Z1 && Datum.le zinstermin tag then
    (match b with | .uebrigesHauptstueckI => ja | .mietzinsbildungUndRichtwerte => nein)
  else offen

/-- **Befund (§ 45 Abs 1 Satz 4 und Parallelstellen):** Begehren am 15. Jänner 2020, die drei Jahre enden am Sonntag, 15. Jänner 2023: Der Antrag am Montag, 16. Jänner, ist rechtzeitig, am 17. nicht (unbefristet), mit behaupteter Hemmung `offen`. Bei laufendem befristetem Mietverhältnis ist er weiter rechtzeitig, nach dessen Ende am 30. Juni 2022 nur bis zum Ablauf der drei Jahre. Begehren am 10. Juni 2024: am 10. Juni 2027 rechtzeitig, am 11. nicht. -/
theorem ueberpruefung_nach_anhebung_grenzen :
    ueberpruefungNachAnhebung (argKalender .offen) (some false) ⟨2020, 1, 15⟩ .laeuft ⟨2023, 1, 16⟩ false = ja ∧
    ueberpruefungNachAnhebung (argKalender .offen) (some false) ⟨2020, 1, 15⟩ .laeuft ⟨2023, 1, 17⟩ false = nein ∧
    ueberpruefungNachAnhebung (argKalender .offen) (some false) ⟨2020, 1, 15⟩ .laeuft ⟨2023, 1, 17⟩ true = offen ∧
    ueberpruefungNachAnhebung (argKalender .offen) (some true) ⟨2020, 1, 15⟩ .laeuft ⟨2023, 1, 17⟩ false = ja ∧
    ueberpruefungNachAnhebung (argKalender .offen) (some true) ⟨2020, 1, 15⟩ (.am ⟨2022, 6, 30⟩) ⟨2023, 1, 17⟩ false = nein ∧
    ueberpruefungNachAnhebung (argKalender .offen) (some false) ⟨2024, 6, 10⟩ .laeuft ⟨2027, 6, 10⟩ false = ja ∧
    ueberpruefungNachAnhebung (argKalender .offen) (some false) ⟨2024, 6, 10⟩ .laeuft ⟨2027, 6, 11⟩ false = nein ∧
    fristbeginnAnhebung ⟨2020, 1, 15⟩ = ⟨2020, 1, 15⟩ := by
  decide +kernel

/-- **Befund (§ 45 Abs 3 Satz 2):** Ab dem Zinstermin gilt für die übrigen Bestimmungen des I. Hauptstücks `ja`, für Mietzinsbildung und Richtwerte `nein`; vorher oder ohne Begehren für einen Gegenstand nach § 1 Abs 4 Z 1 `offen`. -/
theorem hauptstueck_ab_begehren_grenzen :
    hauptstueckIAbBegehren true ⟨2024, 6, 1⟩ ⟨2024, 6, 1⟩ .uebrigesHauptstueckI = ja ∧
    hauptstueckIAbBegehren true ⟨2024, 6, 1⟩ ⟨2024, 6, 1⟩ .mietzinsbildungUndRichtwerte = nein ∧
    hauptstueckIAbBegehren true ⟨2024, 6, 1⟩ ⟨2024, 5, 31⟩ .uebrigesHauptstueckI = offen ∧
    hauptstueckIAbBegehren false ⟨2024, 6, 1⟩ ⟨2024, 7, 1⟩ .uebrigesHauptstueckI = offen := by
  decide

/-- **Befund (§ 45 Abs 1):** Ein Altvertrag vom 28. Februar 1994 wird auf den Betrag der Kategorie angehoben, wenn der bisherige Zins niedriger ist; bei
    gleichem Zins nicht; ein Vertrag vom 1. März 1994 ist nicht erfasst; Abbruch hindert. Je Zeile ein Fall. -/
theorem anhebung45_grenzen :
    anhebung45 grundbetraege ⟨1994, 2, 28⟩ false .a true 174 false = .auf 175 ∧
    anhebung45 grundbetraege ⟨1994, 2, 28⟩ false .a true 175 false = .bisherNichtNiedriger ∧
    anhebung45 grundbetraege ⟨1994, 3, 1⟩ false .a true 100 false = .nichtErfasst ∧
    anhebung45 grundbetraege ⟨1994, 2, 28⟩ false .a true 100 true = .abbruchHindert ∧
    anhebung45 grundbetraege ⟨1994, 2, 28⟩ false .a true 175 true = .abbruchHindert ∧
    anhebung45 grundbetraege ⟨1994, 2, 28⟩ true .d false 100 false = .auf 175 ∧
    anhebung45 grundbetraege ⟨1994, 2, 28⟩ false .b true 131 false = .auf 132 ∧
    anhebung45 grundbetraege ⟨1994, 2, 28⟩ false .c true 87 false = .auf 88 ∧
    anhebung45 grundbetraege ⟨1994, 2, 28⟩ false .d true 87 false = .auf 88 ∧
    anhebung45 grundbetraege ⟨1994, 2, 28⟩ false .d false 65 false = .auf 66 := by
  decide

/-- **Befund (§ 45 Abs 2):** Bei einer Geschäftsräumlichkeit mit zulässigem Zins unter 2,64 Euro geht die Anhebung nur auf zwei Drittel des zulässigen Betrags
    (Beispiel: zulässig 150 Cent, bisher 99 Cent: Anhebung möglich; bisher 100 Cent: zwei Drittel schon erreicht); beim zulässigen Betrag genau an der Schwelle
    (264 Cent) gilt Abs 1 mit dem Betrag der Kategorie A. -/
theorem anhebung45_geschaeft_grenzen :
    anhebung45Geschaeft grundbetraege ⟨1994, 2, 28⟩ 150 99 false = .aufZweiDrittelVon 150 ∧
    anhebung45Geschaeft grundbetraege ⟨1994, 2, 28⟩ 150 100 false = .bisherNichtNiedriger ∧
    anhebung45Geschaeft grundbetraege ⟨1994, 2, 28⟩ 263 100 false = .aufZweiDrittelVon 263 ∧
    anhebung45Geschaeft grundbetraege ⟨1994, 2, 28⟩ 264 100 false = .auf 175 ∧
    anhebung45Geschaeft grundbetraege ⟨1994, 2, 28⟩ 264 175 false = .bisherNichtNiedriger ∧
    anhebung45Geschaeft grundbetraege ⟨1994, 2, 28⟩ 264 174 false = .auf 175 ∧
    anhebung45Geschaeft grundbetraege ⟨1994, 2, 28⟩ 264 100 true = .abbruchHindert ∧
    anhebung45Geschaeft grundbetraege ⟨1994, 3, 1⟩ 264 100 false = .nichtErfasst ∧
    anhebung45Geschaeft grundbetraege ⟨1994, 3, 1⟩ 150 99 false = .nichtErfasst ∧
    anhebung45Geschaeft grundbetraege ⟨1994, 2, 28⟩ 150 99 true = .abbruchHindert := by
  decide

/-- **Befund (§ 45 Abs 3 Satz 1):** Zugang am 1. Mai für den Zinstermin 1. Juni ist rechtzeitig, am 2. Mai nicht; ohne Schriftform nie. Monatsende:
    Zugang am 31. Jänner 2024 für den 29. Februar 2024 ist rechtzeitig (Klemmregel). -/
theorem begehren_rechtzeitig_grenzen :
    begehrenRechtzeitig true ⟨2024, 5, 1⟩ ⟨2024, 6, 1⟩ = true ∧ begehrenRechtzeitig true ⟨2024, 5, 2⟩ ⟨2024, 6, 1⟩ = false ∧
    begehrenRechtzeitig false ⟨2024, 5, 1⟩ ⟨2024, 6, 1⟩ = false ∧ begehrenRechtzeitig true ⟨2024, 1, 31⟩ ⟨2024, 2, 29⟩ = true := by
  decide +kernel

/-- **Befund (Anmerkung zu § 45 Abs 3):** Die Beträge ab 1. Juli 2023 sind höher als die der Stammfassung, in jeder Stufe, und die Reihenfolge der Beträge ist
    erhalten (D unbrauchbar < C < B < A < Schwelle). -/
theorem betraege_ab2023_ordnung :
    grundbetraege.d < betraegeAb2023.d ∧ grundbetraege.c < betraegeAb2023.c ∧ grundbetraege.b < betraegeAb2023.b ∧
    grundbetraege.a < betraegeAb2023.a ∧ grundbetraege.schwelle < betraegeAb2023.schwelle ∧
    betraegeAb2023.d < betraegeAb2023.c ∧ betraegeAb2023.c < betraegeAb2023.b ∧ betraegeAb2023.b < betraegeAb2023.a ∧
    betraegeAb2023.a < betraegeAb2023.schwelle ∧
    betraegeAb2023 = ⟨296, 223, 149, 112, 447⟩ := by
  decide

/-- **Befund (Verlautbarung zum 1. April 2026):** Jeder neue Betrag ist der alte, um ein Prozent erhöht und auf ganze Cent gerundet (`MRG.Wertsicherung.valorisiere` mit 100 Basispunkten: bis zu einem halben Cent
    ab, darüber auf). Die Grenze von einem Prozent gilt vor der Rundung; danach kann der Schritt etwas größer sein (2,96 auf 2,99 Euro sind rund 1,01 Prozent). Die Reihenfolge der Beträge bleibt. -/
theorem betraege_ab2026_ordnung :
    betraegeAb2026.a = Wertsicherung.valorisiere betraegeAb2023.a 100 ∧ betraegeAb2026.b = Wertsicherung.valorisiere betraegeAb2023.b 100 ∧
    betraegeAb2026.c = Wertsicherung.valorisiere betraegeAb2023.c 100 ∧ betraegeAb2026.d = Wertsicherung.valorisiere betraegeAb2023.d 100 ∧
    betraegeAb2026.schwelle = Wertsicherung.valorisiere betraegeAb2023.schwelle 100 ∧
    betraegeAb2026.d < betraegeAb2026.c ∧ betraegeAb2026.c < betraegeAb2026.b ∧ betraegeAb2026.b < betraegeAb2026.a ∧
    betraegeAb2026.a < betraegeAb2026.schwelle := by
  decide

/-! ## § 46: Eintritt in bestehende Hauptmietverträge -/

/-- Die Eintretenden in einen Hauptmietvertrag über eine Wohnung (§ 46 Abs 1 und 2). -/
structure Eintretende where
  /-- Ehegatte, Lebensgefährte oder minderjähriges Kind (§ 42 ABGB) des bisherigen Hauptmieters ist (allein oder mit anderen) eingetreten (Abs 1 Satz 1). -/
  ehegatteLebensgefaehrteKind : Bool
  /-- Eintritt auf Grund einer gerichtlichen Anordnung nach § 87 Abs 2 des Ehegesetzes (Abs 1 Satz 2). -/
  anordnungEhegesetz : Bool
  /-- Andere Angehörige, die in Abs 1 nicht genannt sind, sind (mit)eingetreten (Abs 2). -/
  sonstigeAngehoerige : Bool
  deriving DecidableEq, Repr

/-- Ausgang für den Hauptmietzins nach einem Eintritt. -/
inductive Zins46 where
  /-- Abs 1: Der Vermieter darf nur den bisher begehrbaren Hauptmietzins verlangen. -/
  | bisherigerZins
  /-- Abs 2: Erhöhung bis zu diesem Betrag in Cent je Quadratmeter und Monat. -/
  | erhoehungBis (hoechst : Nat)
  /-- Abs 2 Satz 5: Die Anhebung ist wegen offener Ersatzansprüche nach § 10 nicht zulässig. -/
  | gehindertDurchErsatz
  /-- Der bisherige Hauptmietzins liegt nicht unter dem zulässigen Betrag. -/
  | bisherNichtNiedriger
  /-- Kein am 1. März 1994 bestehender Hauptmietvertrag über eine Wohnung oder kein Eintretender: § 46 ordnet nichts an. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 46 Abs 1 MRG:
    @key p46/abs1/satz1
    @key p46/abs1/satz2
    Ist (mindestens) ein in Abs 1 Genannter eingetreten (Ehegatte, Lebensgefährte, minderjähriges Kind oder auf Grund gerichtlicher Anordnung nach § 87 Abs 2
    Ehegesetz), darf der Vermieter weiterhin nur den Hauptmietzins begehren, den er ohne den Eintritt begehren dürfte; das gilt auch, wenn andere
    Angehörige gemeinsam eintreten. -/
def inAbs1Genannt (e : Eintretende) : Bool := e.ehegatteLebensgefaehrteKind || e.anordnungEhegesetz

/-- § 46 Abs 2 Satz 4 MRG:
    @key p46/abs2/satz4
    Gleiches (Erhöhung wie in Satz 3) gilt, wenn Personen, die in Abs 1 in der bis 28. Februar 1994 geltenden Fassung genannt waren, nach dem 31. Dezember
    1981 und vor dem 1. März 1994 eingetreten sind, aber erst nach dem 28. Februar 1994 die Wohnung auf Dauer verlassen haben oder volljährig geworden sind. -/
def alteFassungErhoehung (eintritt verlassenOderVolljaehrig : Datum) : Bool :=
  nach ⟨1981, 12, 31⟩ eintritt && vor eintritt maerz1994 && nach ⟨1994, 2, 28⟩ verlassenOderVolljaehrig

/-- § 46 Abs 1 bis 2 MRG (Zusammenschau):
    @key p46/abs2/satz1
    @key p46/abs2/satz2
    @key p46/abs2/satz3
    @key p46/abs2/satz5
    Der Hauptmietvertrag über eine Wohnung bestand am 1. März 1994 (`bestandAm1Maerz1994`). Sind nur andere Angehörige eingetreten (Abs 2 Satz 1) oder haben
    alle in Abs 1 Genannten die Wohnung auf Dauer verlassen oder sind volljährig geworden (`alleGenanntenWeg`, Satz 3, Tatsache zum Zinstermin), darf der Vermieter
    ab dem folgenden Zinstermin eine Erhöhung bis zu dem nach § 16 Abs 2 bis 6 zulässigen Betrag (`zulaessig`), „höchstens aber“ bis zur Schwelle (2,64 Euro,
    valorisiert: Satz 2, `Satz45.schwelle`), verlangen, sofern der bisherige Hauptmietzins niedriger ist. Satz 5: Solange Ersatzansprüche nach § 10 für vor dem
    1. März 1994 getätigte Aufwendungen offen sind, die der Mieter geltend macht und der Vermieter nicht zu befriedigen bereit ist (`ersatzOffen`), ist die
    Anhebung nicht zulässig. -/
def zins46 (s : Satz45) (bestandAm1Maerz1994 : Bool) (e : Eintretende) (alleGenanntenWeg : Bool)
    (zulaessig bisher : Nat) (ersatzOffen : Bool) : Zins46 :=
  if !bestandAm1Maerz1994 || !(inAbs1Genannt e || e.sonstigeAngehoerige) then .nichtErfasst
  else if inAbs1Genannt e && !alleGenanntenWeg then .bisherigerZins
  else if bisher < min zulaessig s.schwelle then
    (if ersatzOffen then .gehindertDurchErsatz else .erhoehungBis (min zulaessig s.schwelle))
  else .bisherNichtNiedriger

/-- **Befund (§ 46 Abs 1 und 2):** Tritt nur der Ehegatte ein, bleibt der Zins; tritt er mit sonstigen Angehörigen ein, ebenso; verlassen alle Genannten die
    Wohnung, ist eine Erhöhung bis zum zulässigen Betrag, höchstens zur Schwelle, möglich; nur sonstige Angehörige: gleich; gerichtliche Anordnung nach § 87 Abs 2
    Ehegesetz wirkt wie Abs 1; Ersatzansprüche hindern; ohne Bestand am 1. März 1994 nichts. -/
theorem zins46_beispiele :
    zins46 grundbetraege true (⟨true, false, false⟩ : Eintretende) false 400 100 false = .bisherigerZins ∧
    zins46 grundbetraege true ⟨true, false, true⟩ false 400 100 false = .bisherigerZins ∧
    zins46 grundbetraege true ⟨false, true, false⟩ false 400 100 false = .bisherigerZins ∧
    zins46 grundbetraege true (⟨true, false, false⟩ : Eintretende) true 200 100 false = .erhoehungBis 200 ∧
    zins46 grundbetraege true (⟨false, true, false⟩ : Eintretende) false 400 100 false = .bisherigerZins ∧
    zins46 grundbetraege true (⟨false, false, true⟩ : Eintretende) false 400 100 false = .erhoehungBis 264 ∧
    zins46 grundbetraege true (⟨false, false, true⟩ : Eintretende) false 400 264 false = .bisherNichtNiedriger ∧
    zins46 grundbetraege true (⟨false, false, true⟩ : Eintretende) false 400 263 false = .erhoehungBis 264 ∧
    zins46 grundbetraege true (⟨false, false, true⟩ : Eintretende) false 200 200 false = .bisherNichtNiedriger ∧
    zins46 grundbetraege true (⟨false, false, true⟩ : Eintretende) false 400 100 true = .gehindertDurchErsatz ∧
    zins46 grundbetraege true (⟨false, false, true⟩ : Eintretende) false 400 264 true = .bisherNichtNiedriger ∧
    zins46 grundbetraege false (⟨false, false, true⟩ : Eintretende) false 400 100 false = .nichtErfasst ∧
    zins46 grundbetraege true ⟨false, false, false⟩ false 400 100 false = .nichtErfasst := by
  decide

/-- **Befund (§ 46 Abs 2 Satz 4):** Eintritt am 1. Jänner 1982 (erster Tag nach dem 31. Dezember 1981) und Verlassen am 1. März 1994 (erster Tag nach dem
    28. Februar 1994): gilt; Eintritt am 31. Dezember 1981, am 1. März 1994 oder Verlassen am 28. Februar 1994: gilt nicht. -/
theorem alte_fassung_grenzen :
    alteFassungErhoehung ⟨1982, 1, 1⟩ ⟨1994, 3, 1⟩ = true ∧ alteFassungErhoehung ⟨1981, 12, 31⟩ ⟨1994, 3, 1⟩ = false ∧
    alteFassungErhoehung ⟨1994, 2, 28⟩ ⟨1994, 3, 1⟩ = true ∧ alteFassungErhoehung ⟨1994, 3, 1⟩ ⟨1994, 3, 1⟩ = false ∧
    alteFassungErhoehung ⟨1982, 1, 1⟩ ⟨1994, 2, 28⟩ = false := by
  decide

/-- **Befund (Anmerkung zu § 46 Abs 2 Satz 7):**
    @key p46/abs2/satz7
    Der Höchstbetrag von 2,64 Euro beträgt ab 1. Juli 2023 4,47 Euro; dieser Betrag begrenzt die Erhöhung, auch wenn der nach § 16 Abs 2 bis 6 zulässige Betrag höher ist. -/
theorem hoechstbetrag_2023 : betraegeAb2023.schwelle = 447 ∧ zins46 betraegeAb2023 true (⟨false, false, true⟩ : Eintretende) false 600 100 false = .erhoehungBis 447 := by
  decide

/-- **Befund (§ 46 Abs 2, ab 1. April 2026):** Der Höchstbetrag ist 4,51 Euro; dieser Betrag begrenzt die Erhöhung, auch wenn der zulässige Betrag höher ist. -/
theorem hoechstbetrag_2026 : betraegeAb2026.schwelle = 451 ∧ zins46 betraegeAb2026 true (⟨false, false, true⟩ : Eintretende) false 600 100 false = .erhoehungBis 451 := by
  decide

/-! ## § 46a: Geschäftsräumlichkeiten -/

/-- § 46a Abs 1 MRG:
    @key p46a/abs1
    Bei einem am 1. März 1994 bestehenden Hauptmietvertrag über eine Geschäftsräumlichkeit ist § 12a Abs 3 mit der Maßgabe anzuwenden, dass Änderungen
    unberücksichtigt bleiben, die vor dem 1. Oktober 1993 eingetreten sind: Eine Änderung zählt, wenn der Vertrag am 1. März 1994 bestand (`bestandAm1Maerz1994`), eine Geschäftsräumlichkeit betrifft (`geschaeftsraum`) und sie nicht vor dem 1. Oktober 1993 eingetreten ist. -/
def aenderungZaehlt (bestandAm1Maerz1994 geschaeftsraum : Bool) (eingetreten : Datum) : Bool :=
  bestandAm1Maerz1994 && geschaeftsraum && !(vor eingetreten ⟨1993, 10, 1⟩)

/-- Der erste Tag der schrittweisen Anhebung: „ab dem auf den Todesfall“ (Abs 2) beziehungsweise „auf das Anhebungsbegehren folgenden 1. Jänner“ (Abs 3 bis 5). -/
def folgenderJaenner (ereignis : Datum) : Datum := ⟨ereignis.jahr + 1, 1, 1⟩

/-- § 46a Abs 2 Satz 1 MRG:
    @key p46a/abs2/satz1
    Die schrittweise Anhebung in fünfzehn Jahren: Der Hauptmietzins wird für jedes Kalenderjahr nach dem Todesjahr um jeweils ein Fünfzehntel des bis zum angemessenen
    Hauptmietzins nach § 16 Abs 1 fehlenden Betrags angehoben. Der Zins im Kalenderjahr `jahr` in **Fünfzehntelcent** je Quadratmeter und Monat (damit die Schritte
    ganzzahlig bleiben): `15 * bisher` im Anhebungsjahr 0, danach je Jahr um `angemessen - bisher` mehr, nach 15 Jahren `15 * angemessen`. Ist der bisherige Zins nicht niedriger, bleibt er.
    Die Valorisierung des fehlenden Betrags (§ 16 Abs 6) ist nicht modelliert. -/
def zinsFuenfzehntel (anhebungsjahr jahr bisher angemessen : Nat) : Nat :=
  15 * bisher + min (jahr - anhebungsjahr) 15 * (angemessen - bisher)

/-- **Befund (§ 46a Abs 2 Satz 1):** Im Anhebungsjahr (Todesjahr) bleibt der bisherige Zins; jedes Jahr kommt ein Fünfzehntel dazu; im fünfzehnten Jahr ist der
    angemessene Zins erreicht und er steigt danach nicht weiter (Beispiel bisher 150, angemessen 600 Cent). -/
theorem fuenfzehntel_beispiele :
    zinsFuenfzehntel 2030 2030 150 600 = 15 * 150 ∧ zinsFuenfzehntel 2030 2031 150 600 = 15 * 150 + 450 ∧
    zinsFuenfzehntel 2030 2044 150 600 = 15 * 150 + 14 * 450 ∧ zinsFuenfzehntel 2030 2045 150 600 = 15 * 600 ∧
    zinsFuenfzehntel 2030 2046 150 600 = 15 * 600 ∧ zinsFuenfzehntel 2030 2045 600 150 = 15 * 600 := by
  decide

/-- Der Zins steigt von Jahr zu Jahr nicht (monoton) und liegt nie über dem angemessenen Zins (in Fünfzehntelcent), wenn der bisherige Zins nicht über dem angemessenen liegt. -/
theorem fuenfzehntel_monoton_und_gedeckelt (anhebungsjahr j1 j2 bisher angemessen : Nat) (h : j1 ≤ j2) (hb : bisher ≤ angemessen) :
    zinsFuenfzehntel anhebungsjahr j1 bisher angemessen ≤ zinsFuenfzehntel anhebungsjahr j2 bisher angemessen ∧
    zinsFuenfzehntel anhebungsjahr j2 bisher angemessen ≤ 15 * angemessen := by
  unfold zinsFuenfzehntel
  constructor
  · have : min (j1 - anhebungsjahr) 15 ≤ min (j2 - anhebungsjahr) 15 := by omega
    exact Nat.add_le_add_left (Nat.mul_le_mul_right _ this) _
  · have h1 : min (j2 - anhebungsjahr) 15 * (angemessen - bisher) ≤ 15 * (angemessen - bisher) :=
      Nat.mul_le_mul_right _ (Nat.min_le_right _ _)
    have h2 : 15 * bisher + 15 * (angemessen - bisher) = 15 * angemessen := by omega
    omega

/-- § 46a Abs 2 Satz 2 MRG:
    @key p46a/abs2/satz2
    Solange der Rechtsnachfolger das Unternehmen ohne Änderung der Art der Geschäftstätigkeit fortführt, ist bei der Ermittlung des angemessenen Hauptmietzinses
    die Art der im Mietgegenstand ausgeübten Geschäftstätigkeit zu berücksichtigen. `ja`: zu berücksichtigen; `nein`: Satz 2 ordnet es nicht an (keine Fortführung oder Änderung der Art). -/
def geschaeftsartBeruecksichtigen (fuehrtUnternehmenFort artGeaendert : Bool) : Wertung :=
  ofBool (fuehrtUnternehmenFort && !artGeaendert)

/-- § 46a Abs 3 Satz 1 MRG:
    @key p46a/abs3/satz1
    § 12a Abs 5 ist anzuwenden, wenn der Pachtvertrag nach dem 28. Februar 1994 abgeschlossen wurde. -/
def pachtvertragNeu (abschluss : Datum) : Anwendung := neuWennNach ⟨1994, 2, 28⟩ abschluss

/-- § 46a Abs 3 Satz 2 und 3 MRG:
    @key p46a/abs3/satz2
    @key p46a/abs3/satz3
    Hat der Hauptmieter sein Unternehmen vor dem 1. März 1994 verpachtet und ist das Pachtverhältnis nach dem 28. Februar 1994 noch aufrecht, darf der Vermieter (bei
    niedrigerem bisherigem Zins) die schrittweise Anhebung verlangen; Satz 3: das Recht besteht nur für die Dauer des Pachtverhältnisses (`tag` nicht nach dem Pachtende). -/
def pachtAnhebungMoeglich (bisherNiedriger : Bool) (verpachtetAm : Datum) (pachtEnde : Option Datum) (tag : Datum) : Bool :=
  bisherNiedriger && vor verpachtetAm maerz1994 &&
    (match pachtEnde with
     | none => true
     | some e => Datum.le maerz1994 e && Datum.le tag e)

/-- Die Tatbestände des § 46a Abs 4 in Wertungen. -/
structure Abs4 where
  /-- Hauptmieter ist eine juristische Person oder eine Personengesellschaft des Handelsrechts. -/
  juristischePersonOderPG : Bool
  /-- Tag der Anmietung der Geschäftsräumlichkeit. -/
  angemietetAm : Datum
  /-- Bei Vertragsabschluss war eine freie Mietzinsvereinbarung möglich (`ja`: möglich, dann ist Abs 4 nicht erfüllt). -/
  freieVereinbarungMoeglich : Wertung
  /-- Der bisherige Hauptmietzins ist niedriger als der angemessene nach § 16 Abs 1. -/
  bisherNiedriger : Bool
  /-- Z 1: Änderung der rechtlichen und wirtschaftlichen Einflussmöglichkeiten im Sinne des § 12a Abs 3. -/
  z1Aenderung : Wertung
  /-- Z 2: Keine Mietzinsvereinbarung im Sinn des § 16 Abs 1 Z 7 in der Stammfassung oder anderer gleichartiger Regelungen. -/
  z2KeineVereinbarung : Wertung
  /-- Z 3: Keine Vereinbarung im Sinn der Z 2, obwohl wegen einer Änderung des Vertrages über den Mietgegenstand eine möglich gewesen wäre. -/
  z3KeineVereinbarungObwohlMoeglich : Wertung
  deriving DecidableEq, Repr

/-- § 46a Abs 4 MRG:
    @key p46a/abs4/satz1
    @key p46a/abs4/z1
    @key p46a/abs4/z2
    @key p46a/abs4/z3
    Die schrittweise Anhebung ist möglich, wenn eine juristische Person oder Personengesellschaft vor dem 1. Jänner 1968 gemietet hat, damals eine freie Mietzinsvereinbarung
    nicht möglich war, der bisherige Zins niedriger ist und Z 1 und (Z 2 oder Z 3) erfüllt sind. Lesart: Das Wort „und“ am Ende von Z 1 und das „oder“ am Ende
    von Z 2 verbinden Z 1 mit der Alternative aus Z 2 und Z 3 (siehe „Spannungen“). Feststehende Ausschlüsse schlagen offene Wertungen. -/
def abs4Moeglich (a : Abs4) : Wertung :=
  und (und (ofBool (a.juristischePersonOderPG && vor a.angemietetAm ⟨1968, 1, 1⟩ && a.bisherNiedriger)) (nicht a.freieVereinbarungMoeglich))
    (und a.z1Aenderung (oder a.z2KeineVereinbarung a.z3KeineVereinbarungObwohlMoeglich))

/-- Muster für Abs 4: erfüllt alles (Z 2 erfüllt, Z 3 nicht). -/
def musterAbs4 : Abs4 :=
  ⟨true, ⟨1967, 12, 31⟩, nein, true, ja, ja, nein⟩

/-- **Befund (§ 46a Abs 4):** Das Muster ist erfüllt; Z 3 allein genügt (Alternative); fehlt Z 1, ist es nein, auch wenn Z 2 offen ist (feststehend schlägt
    offen); ein Mietbeginn am 1. Jänner 1968 genügt nicht; Z 2 und Z 3 beide nein: nein; ist Z 1 offen, bleibt es offen. -/
theorem abs4_grenzen :
    abs4Moeglich musterAbs4 = ja ∧
    abs4Moeglich { musterAbs4 with z2KeineVereinbarung := nein, z3KeineVereinbarungObwohlMoeglich := ja } = ja ∧
    abs4Moeglich { musterAbs4 with z1Aenderung := nein, z2KeineVereinbarung := offen } = nein ∧
    abs4Moeglich { musterAbs4 with angemietetAm := ⟨1968, 1, 1⟩ } = nein ∧
    abs4Moeglich { musterAbs4 with z2KeineVereinbarung := nein } = nein ∧
    abs4Moeglich { musterAbs4 with z1Aenderung := offen } = offen ∧
    abs4Moeglich { musterAbs4 with freieVereinbarungMoeglich := ja } = nein ∧
    abs4Moeglich { musterAbs4 with juristischePersonOderPG := false } = nein ∧
    abs4Moeglich { musterAbs4 with bisherNiedriger := false } = nein ∧
    abs4Moeglich { musterAbs4 with freieVereinbarungMoeglich := offen } = offen := by
  decide

/-- § 46a Abs 5 Satz 1 und 2 MRG:
    @key p46a/abs5/satz1
    @key p46a/abs5/satz2
    Ist durch die Veräußerung des Unternehmens ohne Übergang der Hauptmietrechte vor dem 1. Jänner 1982 ein Mietverhältnis entstanden, bei dem im Innenverhältnis die
    Rechte und Pflichten auf den Erwerber übertragen wurden, darf der Vermieter (bei niedrigerem bisherigem Zins) mit schriftlichem Anhebungsbegehren die schrittweise Anhebung
    verlangen, wenn er mit dem Begehren den Erwerber als neuen Hauptmieter anerkennt (`anerkennt`). Satz 2: Mit der Anerkennung erlischt das Hauptmietverhältnis zum Veräußerer
    (siehe `veraeussererVerhaeltnis`). Ausgang: ob die Anhebung nach dieser Bestimmung möglich ist (Wahrheitswert). -/
def anhebungNachVeraeusserung (veraeussertAm : Datum) (innenverhaeltnisUebertragen schriftlich anerkennt bisherNiedriger : Bool) : Bool :=
  vor veraeussertAm inkraft && innenverhaeltnisUebertragen && schriftlich && anerkennt && bisherNiedriger

/-- Wirkung der Anerkennung auf das Hauptmietverhältnis zum Veräußerer (§ 46a Abs 5 Satz 2). -/
def veraeussererVerhaeltnis (anerkennt : Bool) : Wertung := ofBool anerkennt

/-- **Befund (§ 46a Abs 3, 5):** Pachtvertrag vom 1. März 1994 neu, vom 28. Februar nicht; Verpachtung am 28. Februar 1994 und Pacht bis 1. März 1994 genügt, Pachtende
    am 28. Februar 1994 nicht; nach dem Pachtende kein Recht; Veräußerung vor dem 1. Jänner 1982: möglich; am 1. Jänner 1982 nicht; Anerkennung beendet das Verhältnis. -/
theorem pacht_und_veraeusserung_grenzen :
    pachtvertragNeu ⟨1994, 3, 1⟩ = .neu ∧ pachtvertragNeu ⟨1994, 2, 28⟩ = .ungeregelt ∧
    pachtAnhebungMoeglich false ⟨1994, 2, 28⟩ none ⟨2000, 1, 1⟩ = false ∧
    pachtAnhebungMoeglich true ⟨1994, 2, 28⟩ none ⟨2000, 1, 1⟩ = true ∧ pachtAnhebungMoeglich true ⟨1994, 3, 1⟩ none ⟨2000, 1, 1⟩ = false ∧
    pachtAnhebungMoeglich true ⟨1994, 2, 28⟩ (some ⟨1994, 3, 1⟩) ⟨1994, 3, 1⟩ = true ∧
    pachtAnhebungMoeglich true ⟨1994, 2, 28⟩ (some ⟨1994, 2, 28⟩) ⟨1994, 2, 28⟩ = false ∧
    pachtAnhebungMoeglich true ⟨1994, 2, 28⟩ (some ⟨2000, 1, 1⟩) ⟨2000, 1, 2⟩ = false ∧
    pachtAnhebungMoeglich true ⟨1994, 2, 28⟩ (some ⟨2000, 1, 1⟩) ⟨2000, 1, 1⟩ = true ∧
    anhebungNachVeraeusserung ⟨1981, 12, 31⟩ true true true true = true ∧ anhebungNachVeraeusserung ⟨1982, 1, 1⟩ true true true true = false ∧
    anhebungNachVeraeusserung ⟨1981, 12, 31⟩ true true false true = false ∧ anhebungNachVeraeusserung ⟨1981, 12, 31⟩ false true true true = false ∧
    anhebungNachVeraeusserung ⟨1981, 12, 31⟩ true false true true = false ∧ anhebungNachVeraeusserung ⟨1981, 12, 31⟩ true true true false = false ∧
    veraeussererVerhaeltnis true = ja ∧ veraeussererVerhaeltnis false = nein := by
  decide

/-- **Befund (§ 46a Abs 1 und Abs 2 Satz 2, Beginn):** Eine Änderung am 30. September 1993 zählt nicht, am 1. Oktober 1993 zählt sie; die Geschäftsart wird nur bei
    Fortführung ohne Änderung berücksichtigt; die Anhebung beginnt am 1. Jänner nach dem Todestag. -/
theorem aenderung_art_beginn :
    aenderungZaehlt true true ⟨1993, 9, 30⟩ = false ∧ aenderungZaehlt true true ⟨1993, 10, 1⟩ = true ∧
    aenderungZaehlt false true ⟨1993, 10, 1⟩ = false ∧ aenderungZaehlt true false ⟨1993, 10, 1⟩ = false ∧
    geschaeftsartBeruecksichtigen true false = ja ∧ geschaeftsartBeruecksichtigen true true = nein ∧
    geschaeftsartBeruecksichtigen false false = nein ∧ folgenderJaenner ⟨2030, 12, 31⟩ = ⟨2031, 1, 1⟩ := by
  decide

/-! ## § 46b: Anhebungsbegehren -/

/-- Wirkung eines Anhebungsbegehrens nach § 46b Satz 1. -/
inductive Wirkung46b where
  /-- Das Begehren war rechtzeitig und schriftlich: Der angehobene Zins ist zum genannten Zinstermin zu entrichten. -/
  | zumZinstermin
  /-- Verspätetes Begehren bei schrittweiser Anhebung nach § 46a Abs 2 bis 4: Das Anhebungsrecht geht nicht „für das gesamte Kalenderjahr“ verloren. -/
  | keinVerlustFuerKalenderjahr
  /-- Verspätetes Begehren sonst: Satz 1 sagt nicht, was geschieht. -/
  | ungeregelt
  deriving DecidableEq, Repr

/-- § 46b Satz 1 MRG:
    @key p46b/t1/satz1
    Das Anhebungsbegehren ist spätestens einen Monat vor dem Zinstermin schriftlich bekanntzugeben (`begehrenRechtzeitig`); bei schrittweiser Anhebung nach § 46a
    Abs 2 bis 4 bewirkt ein verspätetes Begehren nicht den Verlust des Anhebungsrechts für das gesamte Kalenderjahr. Ein formloses (nicht schriftliches) Begehren ist kein Begehren im Sinn des Satzes (`.ungeregelt`). `schrittweiseAnhebung` darf nur für Anhebungen nach § 46a Abs 2 bis 4 gesetzt werden; die schrittweise Anhebung nach Abs 5 ist von der Ausnahme nicht erfasst. -/
def wirkung46b (schriftlich : Bool) (zugang zinstermin : Datum) (schrittweiseAnhebung : Bool) : Wirkung46b :=
  if !schriftlich then .ungeregelt
  else if begehrenRechtzeitig schriftlich zugang zinstermin then .zumZinstermin
  else if schrittweiseAnhebung then .keinVerlustFuerKalenderjahr
  else .ungeregelt

/-- Der Inhalt der schriftlichen Aufforderung (§ 46b Satz 2). -/
structure Aufforderung where
  /-- Die Höhe des angehobenen Hauptmietzinses ist angegeben. -/
  hoehe : Bool
  /-- Die Nutzfläche des Mietgegenstands ist angegeben. -/
  nutzflaeche : Bool
  /-- Die der Anhebung für das jeweilige Jahr zugrunde liegende Berechnung ist angegeben. -/
  berechnung : Bool
  deriving DecidableEq, Repr

/-- § 46b Satz 2 MRG:
    @key p46b/t1/satz2
    Die schriftliche Aufforderung hat die Höhe des angehobenen Hauptmietzinses, die Nutzfläche und „gegebenenfalls“ die der Anhebung für das jeweilige Jahr zugrunde liegende
    Berechnung zu enthalten (`berechnungErforderlich`: eine schrittweise Anhebung mit Berechnung je Jahr). Ist die Berechnung nicht erforderlich, schadet ihr Fehlen nicht. -/
def aufforderungEntsprichtSatz2 (a : Aufforderung) (berechnungErforderlich : Bool) : Bool :=
  a.hoehe && a.nutzflaeche && (!berechnungErforderlich || a.berechnung)

/-- § 46b Satz 3 MRG:
    @key p46b/t1/satz3
    Bei der Berechnung des angehobenen Hauptmietzinses sind Beträge, die einen halben Cent nicht übersteigen, auf den nächstniedrigeren ganzen Cent abzurunden und Beträge, die
    einen halben Cent übersteigen, aufzurunden. Der Betrag in Hundertstelcent (`h`): Rest bis 50 abrunden (genau ein halber Cent rundet ab), ab 51 aufrunden. -/
def runde (h : Nat) : Nat := (h + 49) / 100

/-- Der angehobene Monatszins in ganzen Cent: Betrag je Quadratmeter in Cent mal Nutzfläche in Hundertstel Quadratmetern ergibt Hundertstelcent; dann gilt Satz 3. -/
def angehobenerMonatszins (jeQmCent flaecheHundertstelQm : Nat) : Nat := runde (jeQmCent * flaecheHundertstelQm)

/-- **Befund (§ 46b Satz 1):** Rechtzeitiges schriftliches Begehren wirkt zum Zinstermin; ein verspätetes bei schrittweiser Anhebung kostet nicht das ganze Jahr; ein
    verspätetes sonst ist ungeregelt; ohne Schriftform ist auch ein früher Zugang verspätet. -/
theorem wirkung46b_beispiele :
    wirkung46b true ⟨2024, 5, 1⟩ ⟨2024, 6, 1⟩ false = .zumZinstermin ∧ wirkung46b true ⟨2024, 5, 2⟩ ⟨2024, 6, 1⟩ true = .keinVerlustFuerKalenderjahr ∧
    wirkung46b true ⟨2024, 5, 2⟩ ⟨2024, 6, 1⟩ false = .ungeregelt ∧ wirkung46b false ⟨2024, 4, 1⟩ ⟨2024, 6, 1⟩ false = .ungeregelt ∧
    wirkung46b false ⟨2024, 4, 1⟩ ⟨2024, 6, 1⟩ true = .ungeregelt := by
  decide +kernel

/-- **Befund (§ 46b Satz 2):** Höhe und Nutzfläche sind stets nötig, die Berechnung nur gegebenenfalls. -/
theorem aufforderung_beispiele :
    aufforderungEntsprichtSatz2 ⟨true, true, false⟩ false = true ∧ aufforderungEntsprichtSatz2 ⟨true, true, false⟩ true = false ∧
    aufforderungEntsprichtSatz2 ⟨true, true, true⟩ true = true ∧ aufforderungEntsprichtSatz2 ⟨false, true, true⟩ false = false ∧
    aufforderungEntsprichtSatz2 ⟨true, false, true⟩ false = false := by
  decide

/-- **Befund (§ 46b Satz 3):** Ein halber Cent (50 Hundertstelcent) rundet ab, ein Hundertstelcent mehr rundet auf; 150 (anderthalb Cent) rundet auf 1, 151 auf 2. -/
theorem runde_grenzen : runde 49 = 0 ∧ runde 50 = 0 ∧ runde 51 = 1 ∧ runde 149 = 1 ∧ runde 150 = 1 ∧ runde 151 = 2 ∧ runde 0 = 0 := by
  decide

/-- Die Rundung weicht höchstens einen halben Cent (50 Hundertstelcent) vom genauen Betrag ab. -/
theorem runde_abweichung (h : Nat) : 100 * runde h ≤ h + 49 ∧ h ≤ 100 * runde h + 50 := by
  unfold runde
  omega

/-- Beispiel: 1,75 Euro je Quadratmeter bei 45,5 Quadratmetern (4550 Hundertstel) sind 7962,5 Cent und werden auf 7962 abgerundet (genau ein halber Cent). -/
theorem monatszins_beispiel : angehobenerMonatszins 175 4550 = 7962 ∧ angehobenerMonatszins 175 4551 = 7964 := by
  decide

/-! ## § 46c: Belohnungstatbestand -/

/-- § 46c Satz 1 MRG:
    @key p46c/t1/satz1
    Vereinbarungen über die Höhe des Hauptmietzinses für eine Wohnung ohne die Beschränkungen des § 16 Abs 2 bis 4 und 6 bis zum angemessenen Betrag bleiben zulässig, wenn
    die Wohnung der Kategorie A oder B (oder C) in ordnungsgemäßem Zustand ist (`ordnungsgemaess`, Wertung) und ihr Standard vom Vermieter nach dem 31. Dezember 1967 durch
    Zusammenlegung, größere Umgestaltung oder erhebliche Mittel (`anhebungsart`, Wertung) angehoben wurde: bei A oder B aus den Kategorien B, C oder D; bei C aus D; und der
    Vermieter die Arbeiten zur Standardanhebung vor dem 1. Oktober 1993 tatsächlich begonnen hat. Die Beweislast trägt der Vermieter (RS0110764); fehlt der Beweis, ist das Ergebnis
    nicht „ja“. -/
def belohnungMoeglich (jetzt frueher : Kategorie) (ordnungsgemaess anhebungsart : Wertung) (angehobenAm arbeitenBegonnenAm : Datum) : Wertung :=
  und (ofBool ((match jetzt, frueher with
                | .a, .b | .a, .c | .a, .d | .b, .c | .b, .d | .b, .b => true
                | .c, .d => true
                | _, _ => false) && nach ⟨1967, 12, 31⟩ angehobenAm && vor arbeitenBegonnenAm ⟨1993, 10, 1⟩))
    (und ordnungsgemaess anhebungsart)

/-- § 46c Satz 2 MRG:
    @key p46c/t1/satz2
    Die Beschränkungen des § 16 Abs 2 bis 4 und 6 werden für bestehende, nach dem 28. Februar 1994 geschlossene und für neue Mietverträge wieder wirksam, sobald nach dem Abschluss der Arbeiten
    zur Standardanhebung ein Zeitraum von zwanzig Jahren verstrichen ist. Lesart: Die Frist endet mit dem Tag gleicher Zahl nach zwanzig Jahren (`Datum.plusJahre`), die Beschränkungen
    gelten ab dem folgenden Tag. -/
def beschraenkungenWiederWirksam (abschlussArbeiten tag : Datum) : Bool :=
  Datum.lt (Datum.plusJahre abschlussArbeiten 20) tag

/-- § 46c Satz 3 MRG:
    @key p46c/t1/satz3
    Bei der Ermittlung des nach Ablauf der zwanzig Jahre zulässigen Hauptmietzinses sind „die Verhältnisse am Ende dieses Zeitraums“ zugrunde zu legen: der Stichtag der Verhältnisse ist
    das Ende der Zwanzigjahresfrist. Die angemessene Berücksichtigung der Aufwendungen des Hauptmieters, die über diesen Zeitpunkt hinaus von objektivem Nutzen sind, ist nicht modelliert. -/
def stichtagVerhaeltnisse (abschlussArbeiten : Datum) : Datum := Datum.plusJahre abschlussArbeiten 20

/-- **Befund (§ 46c Satz 1):** Das Muster (Kategorie A aus D, Anhebung am 1. Jänner 1968, Beginn am 30. September 1993) erfüllt den Belohnungstatbestand; Beginn am 1. Oktober 1993
    oder Anhebung am 31. Dezember 1967 nicht; Kategorie D oder gleichbleibende Kategorie A nie; Kategorie C nur aus D; offene Wertungen halten das Ergebnis offen, wenn nichts ausschließt. -/
theorem belohnung_grenzen :
    belohnungMoeglich .a .d ja ja ⟨1968, 1, 1⟩ ⟨1993, 9, 30⟩ = ja ∧
    belohnungMoeglich .a .d ja ja ⟨1968, 1, 1⟩ ⟨1993, 10, 1⟩ = nein ∧
    belohnungMoeglich .a .d ja ja ⟨1967, 12, 31⟩ ⟨1993, 9, 30⟩ = nein ∧
    belohnungMoeglich .d .d ja ja ⟨1968, 1, 1⟩ ⟨1993, 9, 30⟩ = nein ∧
    belohnungMoeglich .a .a ja ja ⟨1968, 1, 1⟩ ⟨1993, 9, 30⟩ = nein ∧
    belohnungMoeglich .c .d ja ja ⟨1968, 1, 1⟩ ⟨1993, 9, 30⟩ = ja ∧
    belohnungMoeglich .c .b ja ja ⟨1968, 1, 1⟩ ⟨1993, 9, 30⟩ = nein ∧
    belohnungMoeglich .b .b ja ja ⟨1968, 1, 1⟩ ⟨1993, 9, 30⟩ = ja ∧
    belohnungMoeglich .b .c ja ja ⟨1968, 1, 1⟩ ⟨1993, 9, 30⟩ = ja ∧
    belohnungMoeglich .a .d offen ja ⟨1968, 1, 1⟩ ⟨1993, 9, 30⟩ = offen ∧
    belohnungMoeglich .a .d offen ja ⟨1968, 1, 1⟩ ⟨1993, 10, 1⟩ = nein ∧
    belohnungMoeglich .a .d ja nein ⟨1968, 1, 1⟩ ⟨1993, 9, 30⟩ = nein := by
  decide

/-- **Befund (§ 46c Sätze 2 und 3):** Arbeiten, die am 15. Juni 2000 abgeschlossen wurden: Die Beschränkungen gelten am 15. Juni 2020 noch nicht, am 16. Juni 2020 wieder; der Stichtag der
    Verhältnisse ist der 15. Juni 2020. -/
theorem zwanzig_jahre_grenzen :
    beschraenkungenWiederWirksam ⟨2000, 6, 15⟩ ⟨2020, 6, 15⟩ = false ∧ beschraenkungenWiederWirksam ⟨2000, 6, 15⟩ ⟨2020, 6, 16⟩ = true ∧
    stichtagVerhaeltnisse ⟨2000, 6, 15⟩ = ⟨2020, 6, 15⟩ := by
  decide +kernel

end AustrianLawLean.MRG.BestimmungenBestehendeMietvertraege
