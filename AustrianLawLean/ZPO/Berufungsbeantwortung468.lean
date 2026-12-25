import AustrianLawLean.ZPO.Berufung461
import AustrianLawLean.ZPO.FristenFestsetzung
import AustrianLawLean.ZPO.Fristberechnung125

/-!
# Berufungsbeantwortung, Vorlage und Vorprüfung der Berufung (§§ 468 bis 473 ZPO)

Das Modul erfasst den Weg der Berufung vom Prozessgericht erster Instanz zum Berufungsgericht und die Vorprüfung dort: Zustellung der Berufungsschrift und Zurückweisung verspäteter oder unzulässiger Berufungen, die Berufungsbeantwortung mit ihrer Notfrist von vier Wochen, ihren Rügeobliegenheiten und dem Ausschluss neuen Vorbringens (§ 468), die Vorlage der Akten an das Berufungsgericht und die Selbststattgabe gegen ein Versäumungsurteil (§ 469), die Prüfung der Berufungsakten durch den Vorsitzenden (§ 470), die Fälle, in denen die Berufung ohne Tagsatzung vor den Berufungssenat gebracht wird (§ 471), die Unzulässigkeit wegen fehlender Berechtigung oder wegen Verzichts (§ 472) und die Entscheidung des Senats in nicht öffentlicher Sitzung samt vorgängigen Erhebungen (§ 473). Die Notfrist rechnet nach `Bevollmaechtigte34.tagesfristEnde` (§ 125 Abs 1, § 126 Abs 2); die Anmeldung (§ 461 Abs 2) und die Erfordernisse der Berufungsschrift (§ 467) stammen aus `Berufung461`. Wo der Text schweigt, steht ‚nicht geregelt‘ (kein Umkehrschluss), wo er eine Wertung braucht, eine `Wertung` ohne Voreinstellung.

Fassung: RIS, geltende Fassung vom 18. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 468 (`NOR40124570`), § 469 (`NOR40124581`), § 470 (`NOR40105051`), § 471 (`NOR40172761`), § 472 (`NOR12020613`), § 473 (`NOR12020614`).

Zitate:
* **§ 468 ZPO:**
  * § 468 Abs 1 Satz 1: „Im Falle rechtzeitiger Erhebung der Berufung wird die Berufungsschrift dem Gegner des Berufungswerbers unter Bekanntgabe des Berufungsgerichtes zugestellt.“
  * § 468 Abs 1 Satz 2: „Verspätet erhobene Berufungen oder mangels rechtzeitiger Anmeldung der Berufung (§ 461 Abs. 2) unzulässige Berufungen sind vom Prozeßgericht erster Instanz zurückzuweisen.“
  * § 468 Abs 2 Satz 1: „Der Berufungsgegner kann binnen der Notfrist von vier Wochen nach der Zustellung der Berufungsschrift bei dem Prozeßgericht erster Instanz eine Berufungsbeantwortung mittels Schriftsatzes einbringen.“
  * § 468 Abs 2 Satz 2: „Soweit sich der Berufungswerber nicht ausdrücklich auf Feststellungen des Erstgerichts bezieht, ist der Berufungsgegner – vorbehaltlich des § 473a – nicht gehalten, für ihn nachteilige Feststellungen oder zu seinen Lasten vorgefallene Verfahrensfehler mit der Berufungsbeantwortung zu rügen.“
  * § 468 Abs 2 Satz 3: „Will der Berufungsgegner zur Widerlegung der in der Berufungsschrift angegebenen Anfechtungsgründe neue, im bisherigen Verfahren noch nicht vorgebrachte Umstände und Beweise benützen, so hat er das bezügliche tatsächliche und Beweisvorbringen bei sonstigem Ausschluß in dieser Berufungsbeantwortung bekanntzugeben.“
  * § 468 Abs 3: „Auf die Berufungsbeantwortung sind der § 464 Abs. 3 sowie der § 467 Z 4 und 5 sinngemäß anzuwenden.“
  * § 468 Abs 4: „Von der Einbringung der Berufungsbeantwortung ist der Berufungswerber durch Übersendung einer Ausfertigung derselben zu verständigen.“
* **§ 469 ZPO:**
  * § 469 Abs 1 Satz 1: „Nach rechtzeitigem Einlangen der Berufungsbeantwortung oder nach fruchtlosem Ablauf der hiefür offenstehenden Frist hat das Prozeßgericht erster Instanz dem Berufungsgericht die Berufungsschrift und die etwa eingelangte Berufungsbeantwortung mit allen den Rechtsstreit betreffenden Prozeßakten und besonders mit den Ausweisen über die Zustellung des Urteils und der Berufungsschrift vorzulegen.“
  * § 469 Abs 1 Satz 2: „Gibt der Inhalt der Berufungsschrift oder der Berufungsbeantwortung zu einer Erledigung des Prozeßgerichtes erster Instanz Anlaß, so ist diese vorher zu treffen; werden Zustellmängel behauptet, so sind vorher die notwendigen Erhebungen durchzuführen.“
  * § 469 Abs 2: „Wurde der Rechtsstreit durch das angefochtene Urtheil nicht vollständig erledigt und soll die Verhandlung über die noch unerledigten Punkte während des Berufungsverfahrens fortgesetzt werden, so sind dem Berufungsgerichte amtliche Abschriften der auf den Gegenstand des Berufungsverfahrens bezüglichen Theile derjenigen Processacten vorzulegen, welche zugleich für das Verfahren in erster Instanz benöthigt werden.“
  * § 469 Abs 3 Satz 1: „Richtet sich eine auf den Nichtigkeitsgrund des § 477 Abs. 1 Z 4 gestützte Berufung gegen ein Versäumungsurteil (§ 396), so kann das Gericht, dessen Urteil angefochten wird, der Berufung selbst stattgeben.“
  * § 469 Abs 3 Satz 2: „Gegen die Entscheidung ist ein Rechtsmittel nicht zulässig.“
* **§ 470 ZPO:**
  * § 470: „Nach dem Einlangen der Berufungsakten beim Berufungsgericht hat der mit den Verrichtungen eines Vorsitzenden des Berufungssenates betraute Richter die Berufungsakten zu prüfen.“
* **§ 471 ZPO:**
  * § 471 Satz 1: „Auf Grund dieser Prüfung ist die Berufung, ohne dass zunächst eine Tagsatzung zur mündlichen Verhandlung anberaumt würde, vor den Berufungssenat zu bringen:“
  * § 471 Z 1: „wenn das Berufungsgericht zur Entscheidung über die erhobene Berufung nicht zuständig erscheint;“
  * § 471 Z 2: „wenn die Berufung als gesetzlich unzulässig oder nicht in der gesetzlichen Frist erhoben erscheint;“
  * § 471 Z 3: „wenn in der Berufungsschrift das Urtheil nicht angegeben ist, wider welches Berufung erhoben wird, wenn die Berufungsschrift keinen oder keinen bestimmten Berufungsantrag enthält, oder wenn die Berufungsgründe weder ausdrücklich noch durch deutliche Hinweisung einzeln angeführt sind;“
  * § 471 Z 4: „wenn sich die Berufung gegen ein wegen Säumnis einer Partei gefälltes Urtheil darauf gründet, daß eine Versäumung nicht vorliege;“
  * § 471 Z 5: „wenn das Urtheil oder das der Urtheilsfällung vorangegangene Verfahren als nichtig angefochten wird;“
  * § 471 Z 6: „wenn der in das Urteil aufgenommene Ausspruch über die Einreden nach § 239 Abs. 3 Z 1 angefochten wird;“
  * § 471 Z 7: „wenn der mit der Prüfung der Berufungsacten betraute Richter der Ansicht ist, dass das Urtheil oder das demselben vorangegangene Verfahren an einer vom Berufungswerber nicht geltend gemachten Nichtigkeit leide.“
* **§ 472 ZPO:**
  * § 472 Abs 1: „Unzulässig ist die Berufung insbesondere auch dann, wenn sie von einer Person eingebracht wurde, welcher das Rechtsmittel der Berufung nicht zusteht oder welche auf die Berufung giltig Verzicht geleistet hat.“
  * § 472 Abs 2: „Die Wirksamkeit eines nach Verkündung oder Zustellung des erstrichterlichen Urtheiles erklärten Verzichtes auf das Recht der Berufung ist nicht davon abhängig, dass der Gegner die Verzichtleistung angenommen hat.“
* **§ 473 ZPO:**
  * § 473 Abs 1 Satz 1: „Der Berufungssenat entscheidet in den Fällen des §.“
  * § 473 Abs 1 Satz 2: „471 über die Berufung in nicht öffentlicher Sitzung und ohne vorhergehende mündliche Verhandlung durch Beschluss.“
  * § 473 Abs 2: „Hält der Berufungssenat zur Feststellung der Berufungsgründe oder der Nichtigkeit thatsächliche Aufklärungen seitens der Parteien oder des Gerichtes erster Instanz oder andere vorgängige Erhebungen erforderlich, so sind dieselben anzuordnen und mit Benützung der einschlägigen, in den Berufungsschriften enthaltenen Parteiangaben entweder vom Berufungssenate selbst durchzuführen, oder durch einen beauftragten Richter oder das Processgericht erster Instanz durchführen zu lassen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 18. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 468 (32 Treffer), § 469 (5 Treffer), § 470 (1 Treffer), § 471 (39 Treffer), § 472 (35 Treffer), § 473 (15 Treffer); je Paragraph höchstens zehn Rechtssätze gelesen, die übrigen Treffer nicht. Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut (Kennungen `RS…` sind Rechtssätze des OGH; `RW…`, `RI…` und `RSP…` stammen aus Entscheidungen der zweiten Instanz und werden als solche genannt):
* § 468, OGH **RS0119592** (`ECLI:AT:OGH0002:2004:RS0119592`, 3Ob194/04g; 6Ob7/08k; 1Ob52/15a; 2026-10-01): »Einer Berufungsbeantwortung kann, wenn überhaupt, nur eingeschränkt die Funktion eines Rechtsmittels zugebilligt werden. Der Hauptzweck der Berufungsbeantwortung liegt darin, auf die Berufungsausführungen im Einzelnen zu erwidern und damit Argumente für eine Bestätigung der angefochtenen Entscheidung zu liefern. Lediglich zu den Berufungsgründen der unrichtigen Tatsachenfeststellungen und Beweiswürdigung sowie von Verfahrensmängel erster Instanz kann der Berufungsbeantwortung Rechtsmittelfunktion zugebilligt werden (§ 468 Abs 2 iVm § 473a Abs 1 ZPO).« Einordnung: Die Berufungsbeantwortung hat nur eingeschränkt Rechtsmittelfunktion, und zwar zu Tatsachenfeststellung, Beweiswürdigung und Verfahrensmängeln erster Instanz; rechtliche Gründe kann sie nicht eigenständig bekämpfen; der Rechtssatz sagt ‚kann‘ und ‚wenn überhaupt‘ (eine Möglichkeit, keine Anordnung), deshalb hängt das Ergebnis dort von einer Eingabe ab; modelliert in `rechtsmittelfunktionDerBeantwortung`.
* § 468, OGH **RS0041812** (`ECLI:AT:OGH0002:1954:RS0041812`, 3Ob392/54; 3Ob164/56; 1Ob441/57; 2026-06-30): »Die Vorschrift des § 468 Abs 2 ZPO bezieht sich nur auf jene Umstände und Beweise, die die angegebenen Berufungsgründe widerlegen sollen. Das neue Vorbringen muss sich daher auf die Berufungsgründe selbst beziehen, nicht aber auf die behaupteten Ansprüche und Gegenansprüche als solche.« Einordnung: Neues Vorbringen des Berufungsgegners muss sich auf die Berufungsgründe selbst beziehen, nicht auf die Ansprüche und Gegenansprüche; modelliert in `neuesVorbringenDesBerufungsgegners`.
* § 468, OGH **RS0006957** (`ECLI:AT:OGH0002:1976:RS0006957`, 7Ob609/76; 6Ob726/76; 6Ob711/78; 2026-06-25): »Der Rechtssatz, dass ein Rechtsmittel bis zur sicheren Widerlegung von Zweifeln die Vermutung der Rechtzeitigkeit für sich habe (EvBl 1974/30 ua), kann nicht auf Fälle angewendet werden, in denen bereits eine öffentliche Urkunde vorliegt (hier: RS; vgl hiezu Fasching III 364), die zunächst vollen Beweis macht. In solchen Fällen muss der Rechtsmittelwerber den Gegenbeweis führen.« Einordnung: Die Vermutung der Rechtzeitigkeit gilt nicht, wenn eine öffentliche Urkunde (Rückschein) vorliegt, die vollen Beweis macht; modelliert in `vermutungDerRechtzeitigkeit`.
* § 468, OGH **RS0112020** (`ECLI:AT:OGH0002:1999:RS0112020`, 1Ob41/99g; 3Ob331/98t; 10ObS54/00i; 2026-04-08): »Der Berufungswerber stützt sich bei gesetzmäßiger Ausführung einer Rechtsrüge nur nicht auf solche erstrichterlichen Feststellungen "ausdrücklich" im Sinne des Gesetzes, die nicht in dem den Feststellungen vorbehaltenen Urteilsabschnitt, sondern in anderen Urteilsteilen "verborgen" sind.« Einordnung: Ausdrückliche Bezugnahme auf Feststellungen bei der Rechtsrüge; betrifft die Ausführung der Rechtsrüge (§ 467), nicht die Berufungsbeantwortung; nicht modelliert.
* § 468, OGH **RS0007061** (`ECLI:AT:OGH0002:1969:RS0007061`, 6Ob64/69; 1Ob517/81; 7Ob655/84 (7Ob661/84; 2026-02-20): »Die Zurückweisung eines unzulässigen oder verspäteten Rechtsmittels durch das Erstgericht dient im allgemeinen der Vereinfachung der Sache und auch dazu, den höheren Instanzen Arbeit zu ersparen.« Einordnung: Das Erstgericht kann auch ein unzulässiges oder verspätetes Rechtsmittel vorlegen, wenn die Zurückweisung bei uneinsichtigen Personen nur Leerlauf wäre; modelliert in `vorlageUnzulaessigerBerufungZweckmaessig`, Spannung zu Abs 1 Satz 2.
* § 468, OGH **RS0142770** (`ECLI:AT:OGH0002:2025:RS0142770`, 2Ob77/25z; 2025-11-18): »Hat das Berufungsgericht ohne Ergänzung des Beweisverfahrens eine weitere Feststellung getroffen und bezieht sich die Rechtsrüge der Revision auch auf diese Feststellung, so ist der Revisionsgegner gehalten, das Treffen der Feststellung in der Revisionsbeantwortung als primären Mangel des Berufungsverfahrens zu rügen.« Einordnung: Gilt der Revisionsbeantwortung (Rügepflicht bei Feststellung des Berufungsgerichts ohne Beweisverfahren); Revisionsrecht, nicht modelliert.
* § 468, OGH **RS0042740** (`ECLI:AT:OGH0002:1953:RS0042740`, 3Ob14/53; 4Ob208/53; 2Ob555/53; 2025-07-17): »Die siegreiche Partei ist nicht genötigt, in der Berufungsmitteilung oder Berufungsverhandlung die ihr ungünstigen Feststellungen des erstinstanzlichen Verfahrens zu bekämpfen, wenn sie im Revisionsverfahren diese Feststellungen angreifen will.« Einordnung: Die siegreiche Partei muss ungünstige Feststellungen nicht in der Berufungsbeantwortung bekämpfen, um sie in der Revision anzugreifen; steht in Spannung zu RS0105645 (siehe Spannungen); nicht modelliert, weil sie die Revision betrifft.
* § 468, OGH **RS0006965** (`ECLI:AT:OGH0002:1973:RS0006965`, 6Ob155/73; 6Ob259/74; 1Ob123/75; 2023-10-25): »Ein Rechtsmittel hat in dem Sinn die Vermutung der Rechtzeitigkeit für sich, als es jedenfalls entgegenzunehmen und sachlich zu erledigen ist, solange nicht seine Verspätung durch die Aktenlage eindeutig ausgewiesen ist. Die Ergebnislosigkeit von Erhebungen über die Rechtzeitigkeit wirkt zum Vorteil des Rechtsmittelwerbers.« Einordnung: Vermutung der Rechtzeitigkeit: Das Rechtsmittel ist entgegenzunehmen und sachlich zu erledigen, solange die Verspätung nicht durch die Aktenlage eindeutig ausgewiesen ist; modelliert in `vermutungDerRechtzeitigkeit`.
* § 468, OGH **RS0119339** (`ECLI:AT:OGH0002:2004:RS0119339`, 1Ob259/03z; 2Ob286/05f; 1Ob134/07y; 2023-03-24): »Bezieht sich der Revisionswerber ausdrücklich auf bestimmte Feststellungen, dann ist der Revisionsgegner dazu verhalten, diese ihm nachteiligen Feststellungen beziehungsweise die Nichterledigung seiner Beweisrüge in seiner Berufung in der Revisionsbeantwortung zu rügen; andernfalls ist von den getroffenen Feststellungen auszugehen.« Einordnung: Revisionsgegner muss bei ausdrücklicher Bezugnahme des Revisionswerbers auf Feststellungen diese in der Revisionsbeantwortung rügen; Revisionsrecht, nur als Hinweis auf die Berufung herangezogen (Rügepflicht nach RS0113473 bei § 473a); nicht modelliert.
* § 468, OGH **RS0041806** (`ECLI:AT:OGH0002:1985:RS0041806`, 4Ob508/85; 8Ob602/86; 2Ob32/90; 2021-06-22): »Wird in der Berufungsbeantwortung eine Beweisrüge erhoben, mit welcher sich das Berufungsgericht nicht, und zwar auch nicht schlüssig, auseinandergesetzt hat, muss der betroffenen Partei das Recht eingeräumt werden, den Mangel des Berufungsverfahrens auch noch mit außerordentlicher Revision zu rügen.« Einordnung: Eine in der Berufungsbeantwortung erhobene Beweisrüge, mit der sich das Berufungsgericht nicht auseinandersetzt, kann mit außerordentlicher Revision gerügt werden; Revisionsrecht, nicht modelliert.
* § 469, OGH **RS0041846** (`ECLI:AT:OGH0002:1987:RS0041846`, 10ObS7/87; 10ObS28/87; 10ObS165/93; 2025-06-25): »Entzug des Parteiengehörs durch einen ungesetzlichen Vorgang liegt vor, wenn die Berufungsbeantwortung dem Berufungsgericht nicht vorgelegt wurde und die Partei mangels einer Berufungsverhandlung nicht imstande war, ihr Vorbringen vorzutragen.« Einordnung: Nichtvorlage der Berufungsbeantwortung ohne Berufungsverhandlung ist ein Entzug des Parteiengehörs durch ungesetzlichen Vorgang; modelliert in `parteiengehoerEntzogenDurchNichtvorlage`.
* § 469, OLG Wien **RW0000867** (`ECLI:AT:OLG0009:2016:RW0000867`, 15R179/16b; 2016-11-28): »Die Unanfechtbarkeit des Beschlusses, mit dem das Erstgericht der Berufung nach § 469 Abs 3 ZPO selbst stattgibt, erfasst nicht die darin aufgenommene Kostenentscheidung.« Einordnung: Zweite Instanz (Oberlandesgericht, Rechtssatz RW…): Die Unanfechtbarkeit der Selbststattgabe erfasst nicht die Kostenentscheidung; modelliert in `rechtsmittelGegenSelbststattgabeNachRW`, Spannung zu Abs 3 Satz 2.
* § 469, OGH **RS0116288** (`ECLI:AT:OGH0002:2002:RS0116288`, 3Ob23/02g; 3Ob11/11f; 2Ob249/12z; 2015-05-20): »Nach dem gemäß § 78 EO auch im Exekutionsverfahren analog anzuwendenden § 469 Abs 1 ZPO hat das Erstgericht im Falle von Formmängeln der Rechtsmittelschrift vor Vorlage eines Rechtsmittels allenfalls erforderliche Verbesserungsversuche vorzunehmen.« Einordnung: Verbesserungsversuche des Erstgerichts vor der Vorlage bei Formmängeln der Rechtsmittelschrift, im Exekutionsverfahren analog über § 78 EO; modelliert in `verbesserungsversuchVorVorlage`.
* § 469, OGH **RS0105645** (`ECLI:AT:OGH0002:1996:RS0105645`, 1Ob2221/96s; 1996-07-26): »Wenn es die im Verfahren erster Instanz siegreiche Partei unterläßt, für ihren Prozeßstandpunkt nachteilige Feststellungen im Berufungsverfahren konkret zu bekämpfen, kann das in einer außerordentlichen Revision nicht mehr nachgeholt werden.« Einordnung: Die siegreiche Partei kann nachteilige Feststellungen, die sie in der Berufung nicht bekämpft hat, in der außerordentlichen Revision nicht mehr angreifen; steht in Spannung zu RS0042740; Revisionsrecht, nicht modelliert.
* § 469, OGH **RS0041849** (`ECLI:AT:OGH0002:1960:RS0041849`, 3Ob32/60 (3Ob33/60, 3Ob34/60); 1960-02-09): »Findet das Erstgericht den Antrag des Berufungsgegners, das Rechtsmittel als verspätet zurückzuweisen, als unbegründet, so legt es den Akt, ohne dieses Begehren zu erledigen, der zweiten Instanz vor.« Einordnung: Das Erstgericht legt den Akt vor, ohne den Antrag auf Zurückweisung als verspätet zu erledigen, wenn es ihn für unbegründet hält; modelliert in `vorlageOhneErledigungDesVerspaetungsantrags`.
* § 470, OGH **RS0041872** (`ECLI:AT:OGH0002:1993:RS0041872`, 1Fs1/93; 1993-05-05): »Die nach einem vorangehenden Aktenstudium vorzunehmende Ausschreibung einer Berufungsverhandlung ist nicht ein bloßer Formalakt und daher auch nicht unter den Begriff "andere Beschlüsse und Zwischenerledigungen" (§ 110 Abs 1 Geo) zu subsumieren.« Einordnung: Die Ausschreibung einer Berufungsverhandlung nach dem Aktenstudium ist kein Formalakt, rund zweieinhalb Monate gelten als erreichbar; eine Geschäftsordnungsfrage ohne Frist im Gesetz, nicht modelliert.
* § 471, OGH **RS0006451** (`ECLI:AT:OGH0002:1954:RS0006451`, 1Ob715/54; 1Ob802/54; 7Ob2/73; 2026-06-23): »Die Frage der Zulässigkeit des Rechtsmittels ist vor der Frage der Rechtzeitigkeit desselben zu prüfen.« Einordnung: Die Zulässigkeit des Rechtsmittels ist vor der Rechtzeitigkeit zu prüfen; modelliert in `pruefungDesMangels` (Reihenfolge).
* § 471, OGH **RS0035572** (`ECLI:AT:OGH0002:1955:RS0035572`, Prä290/55; 1Ob156/56; 3Ob443/56 (3Ob444/56); 2026-06-16): »Prozesshindernisse können in höherer Instanz auch von Amts wegen nicht mehr wahrgenommen werden, wenn eine noch bindende Entscheidung über das Prozesshindernis entgegensteht.« Einordnung: Prozesshindernisse können bei bindender Vorentscheidung nicht mehr wahrgenommen werden; Fragen der Bindung, nicht modelliert.
* § 471, OGH **RS0042235** (`ECLI:AT:OGH0002:1966:RS0042235`, 5Ob264/66; 6Ob39/69; 4Ob517/69; 2024-08-26): »Bei Anwendung des § 471 Z 3 ZPO ist kein allzustrenger Maßstab anzulegen (vgl 5 Ob 278/63). Der Berufungsantrag muss nicht dem Wortlaut des § 467 Z 3 ZPO entsprechen, es genügt, wenn aus der Berufungsschrift eindeutig entnommen werden kann, welche Entscheidung der Berufungswerber anstrebt.« Einordnung: Bei § 471 Z 3 gilt kein allzu strenger Maßstab; der Berufungsantrag muss nicht dem Wortlaut entsprechen, ein fehlender wird nicht ergänzt; modelliert in `z3MangelVorhanden`.
* § 471, OLG Innsbruck **RI0100227** (`ECLI:AT:OLG0819:2024:RI0100227`, 3R31/24v; 2024-07-11): »Die weite Formulierung des § 471 Z 4 ZPO umfasst nicht nur die Fälle, in denen ein Versäumungsurteil wegen Nichtigkeit im Sinn des § 477 Abs 1 Z 4 und Z 5 ZPO bekämpft wird, sondern auch jene, in denen die Ursache für die unterstellte Säumnis das Ergebnis eines Verfahrensmangels oder einer unrichtigen rechtlichen Beurteilung ist, zB wenn die materiellen Voraussetzungen für die Fällung eines Versäumungsurteils wegen Säumnis bei Erstattung der Klagebeantwortung nicht vorliegen.« Einordnung: Zweite Instanz (Oberlandesgericht, Rechtssatz RI…): Z 4 erfasst auch Fälle, in denen die unterstellte Säumnis auf einem Verfahrensmangel oder einer unrichtigen rechtlichen Beurteilung beruht; modelliert in `z4NachRechtssatz`, Spannung zum Wortlaut.
* § 471, OLG Innsbruck **RI0100140** (`ECLI:AT:OLG0819:2023:RI0100140`, 23Rs5/23s; 13Ra30/23v; 2023-11-28): »Die gesetzmäßige (auch sog: rechtsprechungskonforme) Ausführung des Berufungsgrunds der unrichtigen Tatsachenfeststellung aufgrund unrichtiger Beweiswürdigung erfordert es nicht nur deutlich zu machen, welche konkrete Tatsachenfeststellung (dh welche Sätze/welcher Satz) des Urteils der Berufungswerber bekämpft und „ersetzt wissen will“, sondern es muss auch hinreichend klar werden, welche Feststellungen er statt dieser im Detail zu treffen wünscht.« Einordnung: Zweite Instanz (Oberlandesgericht, Rechtssatz RI…): Gesetzmäßige Ausführung der Beweisrüge verlangt Benennung der bekämpften und der begehrten Ersatzfeststellung; betrifft die Berufungsgründe (§ 467 Z 3), nicht modelliert.
* § 471, OGH **RS0041861** (`ECLI:AT:OGH0002:1992:RS0041861`, 1Ob640/92; 7Ob58/00f; 6Ob53/02s; 2021-10-22): »Eine nur aus unzulässigen Rechtsmittelgründen erhobene Berufung ist einer gesetzlich unzulässigen Berufung gleichzustellen.« Einordnung: Eine nur aus unzulässigen Rechtsmittelgründen erhobene Berufung ist einer gesetzlich unzulässigen gleichzustellen; modelliert in `nurUnzulaessigeGruende` (Eingabe ‚nur unzulässige Gründe‘, Ausgang `besteht` oder ‚nicht geregelt‘).
* § 471, OGH **RS0042160** (`ECLI:AT:OGH0002:1965:RS0042160`, 2Ob259/65; 2Ob32/67; 2Ob288/67; 2020-05-27): »Das Rechtsmittel entspricht nur dann den formellen Erfordernissen, wenn sich aus dem Antrag und der Begründung der Umfang der Anfechtung des Urteiles ergibt; andernfalls ist es zu verwerfen.« Einordnung: Das Rechtsmittel entspricht nur dann den formellen Erfordernissen, wenn sich der Umfang der Anfechtung aus Antrag und Begründung ergibt; sonst ist es zu verwerfen; in `z3MangelVorhanden` über den Umfang berücksichtigt.
* § 471, OGH **RS0041863** (`ECLI:AT:OGH0002:1992:RS0041863`, 1Ob640/92; 3Ob518/93; 2Ob589/94; 2018-06-28): »Berufung nur aus dem auch in dieser Richtung ausgeführten Berufungsgrund der unrichtigen Beweiswürdigung erhoben, ist die Berufung zurückzuweisen.« Einordnung: Rechtssatz zu einer Berufung bei einem Streitgegenstand, der 15 000 Schilling nicht übersteigt; Betrag in Schilling, § 501 gehört nicht zu diesem Paket; nicht modelliert.
* § 471, OGH **RS0041334** (`ECLI:AT:OGH0002:1975:RS0041334`, 2Ob155/75; 2Ob149/09i; 5Ob120/17h; 2017-08-29): »Die Partei, die einen der selbständigen Rechtskraft fähigen Ausspruch nicht mit Berufung angefochten hat, ist nicht berechtigt, diesen mit Revision zu bekämpfen; diese ist insoweit als unzulässig zurückzuweisen.« Einordnung: Wer einen selbständig rechtskraftfähigen Ausspruch nicht mit Berufung angefochten hat, kann ihn nicht mit Revision bekämpfen; Revisionsrecht, nicht modelliert.
* § 471, OGH **RS0041052** (`ECLI:AT:OGH0002:1967:RS0041052`, 1Ob22/67; 5Ob167/67 (5Ob181/67); 6Ob303/68; 2016-10-18): »Zur Frage, ob und inwieweit bei Erfolglosigkeit einer Berufung, mit der eine Versäumung bestritten worden war, ein weiterer Rechtszug besteht (unter Verwertung von 1 Ob 592/54 und 2 Ob 503/54, beide JBl 1955,21, sowie der Lehre Novaks und Faschings).« Einordnung: Rechtssatz ohne eigene Aussage zur Frage, ob nach erfolgloser Berufung gegen die Annahme einer Versäumung ein weiterer Rechtszug besteht; nicht modelliert.
* § 472, OGH **RS0104364** (`ECLI:AT:OGH0002:1996:RS0104364`, 1Ob2155/96k; 8ObA218/99p; 10ObS276/01p; 2026-10-22): »Nach Entscheidung und Abgabe des Aktes an die Kanzlei ist die Zurückziehung des Rechtsmittels nicht mehr zulässig.« Einordnung: Nach Entscheidung und Abgabe des Aktes an die Kanzlei ist die Zurückziehung des Rechtsmittels nicht mehr zulässig; modelliert in `zuruecknahmeNachRechtsprechung` im Modul `Berufungszuruecknahme484`.
* § 472, OGH **RS0125569** (`ECLI:AT:OGH0002:2009:RS0125569`, 5Ob184/09h; 3Ob27/14p; 5Ob105/19f; 2025-09-30): »Aus der grundsätzlichen Selbständigkeit und Parallelität der Rechtsstreitigkeiten ergibt sich, dass ein Streitgenosse sich nur durch die Entscheidung gegenüber seinem Gegner, nicht aber gegenüber den anderen Streitgenossen beschwert erachten kann.« Einordnung: Ein Streitgenosse ist nur durch die Entscheidung gegenüber seinem Gegner beschwert (notwendige Bedingung: bei Entscheidung gegenüber anderen Streitgenossen ausgeschlossen, sonst allein keine Beschwer); modelliert in `streitgenosseBeschwert`.
* § 472, OGH **RS0041842** (`ECLI:AT:OGH0002:1949:RS0041842`, 1Ob392/49; 3Ob335/55; 7Ob96/56; 2024-06-26): »Die sachliche Erledigung einer verspäteten oder nach ausdrücklichem Verzicht erhobenen Berufung durch das Berufungsgericht begründet Nichtigkeit, die mit dem Revisionsgrund des § 503 Z 1 ZPO geltend gemacht werden kann.« Einordnung: Die sachliche Erledigung einer verspäteten oder nach ausdrücklichem Verzicht erhobenen Berufung begründet Nichtigkeit; modelliert in `nichtigkeitBeiSachentscheidung`.
* § 472, OGH **RS0049127** (`ECLI:AT:OGH0002:1950:RS0049127`, 3Ob194/50; 3Ob402/54; 1Ob28/75; 2022-06-22): »Ein Verzicht auf Rechtsmittel kann namens eines Minderjährigen nur vom ehelichen Vater oder Vormund mit Genehmigung des Vormundschaftsgerichtes, vom Armenvertreter mit Genehmigung des ehelichen Vaters oder Vormundes und des Vormundschaftsgerichtes gültig abgegeben werden.« Einordnung: Rechtssatz zum Rechtsmittelverzicht namens eines Minderjährigen mit Begriffen früherer Rechtslage (‚ehelicher Vater‘, ‚Vormundschaftsgericht‘); ob er in dieser Form noch gilt, ist nicht geprüft; nicht modelliert.
* § 472, OGH **RS0049083** (`ECLI:AT:OGH0002:1965:RS0049083`, 8Ob76/65; 1Ob28/75; 5Ob504/83; 2022-06-22): »Die Unterlassung der Erhebung eines Rechtsmittels und die Außerstreitstellung von Tatsachen in einem Rechtsstreit durch den Beistand der beschränkt entmündigten Partei oder durch den Machthaber des Beistandes bedarf, da es sich nicht um Dispositivhandlungen handelt, nicht der pflegschaftsbehördlichen Genehmigung.« Einordnung: Rechtssatz zum Beistand der ‚beschränkt entmündigten‘ Partei; ob die Rechtsfigur noch gilt, ist nicht geprüft; nicht modelliert.
* § 472, OGH **RS0109396** (`ECLI:AT:OGH0002:1998:RS0109396`, 2Ob64/98p; 1Ob291/00a; 6Ob10/07z; 2017-06-28): »Bei Entscheidungen in der Hauptsache sind grundsätzlich nur die Parteien rechtsmittellegitimiert.« Einordnung: Grundsätzlich sind nur die Parteien rechtsmittellegitimiert; die unrichtige Bezeichnung einer Partei schadet nicht, wenn erkennbar ist, wer gemeint ist; in `rechtsmittelStehtZu` als Wertung der Eingabe berücksichtigt.
* § 472, OGH **RS0035560** (`ECLI:AT:OGH0002:1951:RS0035560`, 3Ob721/51; 1Ob165/58; 1Ob213/67; 2013-07-09): »Auch wenn eine Partei erst nach Ablauf der Rechtsmittelfrist die Erklärung abgegeben hat, auf ein Rechtsmittel zu verzichten, ist das von ihrem streitgenössischen Nebenintervenienten eingebrachte Rechtsmittel zurückzuweisen.« Einordnung: Das Rechtsmittel des streitgenössischen Nebenintervenienten ist zurückzuweisen, wenn die Partei nach Ablauf der Rechtsmittelfrist auf ein Rechtsmittel verzichtet; modelliert in `nebenintervenientenRechtsmittelZurueckzuweisen`.
* § 472, OGH **RS0014756** (`ECLI:AT:OGH0002:1971:RS0014756`, 6Ob70/71; 3Ob161/74; 6Ob778/80; 2007-02-15): »Willensmängel bei Abgabe prozessualer Erklärungen sind ohne Bedeutung, weil auf sie nicht die Grundsätze des Privatrechtes anzuwenden sind.« Einordnung: Willensmängel bei prozessualen Erklärungen sind ohne Bedeutung, ebenso beim Rechtsmittelverzicht; modelliert in `verzichtTrotzWillensmangel`.
* § 472, OGH **RS0037317** (`ECLI:AT:OGH0002:1951:RS0037317`, 2Ob842/50; 2Ob135/55; 5Ob66/58; 2006-02-15): »Ein Rechtsmittelverzicht kann außergerichtlich zwischen den Parteien vereinbart werden, ist jedoch nicht schon durch Zahlung der Prozeßkosten gegeben.« Einordnung: Ein Rechtsmittelverzicht kann außergerichtlich vereinbart werden, ist aber nicht schon durch Zahlung der Prozesskosten gegeben; modelliert in `verzichtLiegtVor`.
* § 472, OGH **RS0037278** (`ECLI:AT:OGH0002:1974:RS0037278`, 3Ob161/74; 3Ob146/75; 5Ob660/82; 2006-02-15): »Ein Rechtsmittelverzicht muß ausdrücklich erfolgen - eine bloß schlüssige Verzichtserklärung reicht nicht aus.« Einordnung: Ein Rechtsmittelverzicht muss ausdrücklich erfolgen, das Wort ‚Verzicht‘ ist nicht nötig; modelliert in `verzichtLiegtVor`.
* § 473, OGH **RS0041857** (`ECLI:AT:OGH0002:1992:RS0041857`, 7Ob519/92; 7Ob597/92; 10ObS165/95; 2020-11-25): »In aus verfassungsrechtlichen Erwägungen gebotener Anwendung des § 509 Abs 3 ZPO auch auf das Rechtsmittelverfahren vor den Rekursgerichten muss den Parteien zur Wahrung des rechtlichen Gehörs Gelegenheit gegeben werden, zu den Ergebnissen der Erhebungen oder Beweisaufnahmen Stellung zu nehmen.« Einordnung: Zur Wahrung des rechtlichen Gehörs ist den Parteien Gelegenheit zur Stellungnahme zu den Ergebnissen der Erhebungen zu geben; Grundlage ist die Anwendung des § 509 Abs 3 ZPO im Rekursverfahren (Analogie); in `stellungnahmeZuErhebungen` zusammen mit RS0041874 modelliert.
* § 473, OGH **RS0041052** (`ECLI:AT:OGH0002:1967:RS0041052`, 1Ob22/67; 5Ob167/67 (5Ob181/67); 6Ob303/68; 2016-10-18): »Zur Frage, ob und inwieweit bei Erfolglosigkeit einer Berufung, mit der eine Versäumung bestritten worden war, ein weiterer Rechtszug besteht (unter Verwertung von 1 Ob 592/54 und 2 Ob 503/54, beide JBl 1955,21, sowie der Lehre Novaks und Faschings).« Einordnung: Siehe oben zu § 471; nicht modelliert.
* § 473, OGH **RS0041889** (`ECLI:AT:OGH0002:1965:RS0041889`, 4Ob506/65; 6Ob303/68; 6Ob323/68; 2016-10-18): »Kein Rekurs gegen die Verwerfung der Berufung nach § 471 Z 4 ZPO.« Einordnung: Gegen die Verwerfung der Berufung nach § 471 Z 4 gibt es keinen Rekurs; modelliert in `rekursGegenVerwerfungNachZ4`.
* § 473, OGH **RS0041874** (`ECLI:AT:OGH0002:1989:RS0041874`, 10ObS47/89; 10ObS396/90; 7Ob519/92; 2013-12-17): »Führt das Berufungsgericht Erhebungen zur Feststellung eines in der Berufung behaupteten Verfahrensmangels durch, so muss es, wenn nicht eine mündliche Berufungsverhandlung anberaumt wird, den Parteien Gelegenheit geben, zu den Ergebnissen der Erhebungen Stellung zu nehmen.« Einordnung: Führt das Berufungsgericht Erhebungen zu einem behaupteten Verfahrensmangel durch, muss es ohne mündliche Berufungsverhandlung den Parteien Gelegenheit zur Stellungnahme geben; modelliert in `stellungnahmeZuErhebungen`.
* § 473, OGH **RS0041831** (`ECLI:AT:OGH0002:1973:RS0041831`, 7Ob43/73; 7Ob190/74; 7Ob585/87; 2010-11-11): »Nach § 473 Abs 2 ZPO sind tatsächliche Aufklärungen seitens der Parteien oder des Gerichtes erster Instanz oder andere vorgängige Erhebungen, die der Berufungssenat zur Feststellung der Berufungsgründe oder der - nach § 471 Z 5 behaupteten oder nach § 471 Z 7 selbst wahrgenommenen - Nichtigkeit erforderlich hält, anzuordnen und mit Benützung der einschlägigen, in den Berufungsschriften enthaltenen Parteiangaben entweder vom Berufungssenate selbst durchzuführen oder durch einen beauftragten Richter oder das Prozessgericht erster Instanz durchführen zu lassen. Im letzteren Fall handelt es sich nicht um formelle Beweisaufnahmen und noch weniger um die Ergänzung des erstgerichtlichen Erkenntnisverfahrens. Für eine Zurückverweisung der Rechtssache an das Erstgericht gemäß § 496 Abs 1 ZPO, der die Sach - Erledigung betrifft (Fasching IV 205), bleibt kein Raum.« Einordnung: Erhebungen nach Abs 2 sind keine formellen Beweisaufnahmen; für eine Zurückverweisung nach § 496 Abs 1 bleibt kein Raum; modelliert in `zurueckverweisungZurNichtigkeitspruefung`.
* § 473, OGH **RS0041891** (`ECLI:AT:OGH0002:1974:RS0041891`, 6Ob94/74; 5Ob275/08i; 2009-01-13): »Der Senat hat bei Vorliegen einer der in § 471 ZPO genannten Gründe auch dann in nichtöffentlicher Sitzung zu entscheiden, wenn die Anberaumung einer mündlichen Berufungsverhandlung beantragt wurde.« Einordnung: Bei einem Grund des § 471 entscheidet der Senat auch dann in nicht öffentlicher Sitzung, wenn eine Berufungsverhandlung beantragt wurde; modelliert in `senatEntscheidetOhneVerhandlung`.
* § 473, OGH **RS0041847** (`ECLI:AT:OGH0002:1980:RS0041847`, 1Ob788/79; 7Ob585/87; 10ObS47/89; 2005-12-19): »Die Regelungen des Berufungsvorverfahrens (§ 473 Abs 2 ZPO) und des Rekursverfahrens (§ 526 Abs 1 ZPO) stimmen darin überein, daß das Rechtsmittelgericht zwar die ihm erforderlichen erscheinenden Erhebungen durchführen oder veranlassen kann, aber keine mündliche Verhandlung anzuordnen hat.« Einordnung: Erhebungen im Berufungsvorverfahren können nicht zu einer Umwürdigung unmittelbar aufgenommener Beweise führen; modelliert in `umwuerdigungDurchErhebungen`.
* § 473, OGH **RS0108945** (`ECLI:AT:OGH0002:1997:RS0108945`, 6Ob358/97h; 7Ob244/04i; 2004-12-15): »Das Rekursgericht kann im Verfahren nach § 7 Abs 3 EO in sinngemäßer Anwendung der Bestimmungen über das Vorverfahren vor dem Berufungsgericht ohne Verstoß gegen die vom verstärkten Senat in SZ 66/164 ausgesprochenen Grundsätze vom Erstgericht unterlassene, aber erforderliche Beweisaufnahmen durch einen beauftragten Richter nachholen.« Einordnung: Betrifft das Verfahren nach § 7 Abs 3 EO (sinngemäße Anwendung auf das Rekursgericht); nicht modelliert.
* § 473, OGH **RS0041850** (`ECLI:AT:OGH0002:1966:RS0041850`, 5Ob119/66; 1Ob284/67; 7Ob58/83; 1999-08-05): »§ 473 ZPO läßt Erhebungen seitens des Berufungsgerichtes ohne Zustimmung der Parteien und ohne die Kontrolle der kontradiktorischen Verhandlung zu.« Einordnung: Erhebungen nach § 473 sind ohne Zustimmung der Parteien und ohne kontradiktorische Verhandlung zulässig; in `erhebungenAnzuordnen` und `umwuerdigungDurchErhebungen` berücksichtigt.
* § 473, OGH **RS0041893** (`ECLI:AT:OGH0002:1990:RS0041893`, 10ObS369/90; 1990-11-20): »Der Beweis, daß ein auf dem Rückschein als Inhalt dieser Sendung bezeichnetes Zustellstück nicht enthalten war, ist zulässig.« Einordnung: Der Beweis, dass ein Zustellstück nicht in der Sendung enthalten war, ist zulässig; eine Frage des Zustellbeweises, nicht modelliert.

## Spannungen

### Zurückweisung verspäteter oder unzulässiger Berufungen durch das Erstgericht
**Art:** Höchstgericht

**Wortlaut:** § 468 Abs 1 Satz 2 ZPO (`NOR40124570`): „Verspätet erhobene Berufungen oder mangels rechtzeitiger Anmeldung der Berufung (§ 461 Abs. 2) unzulässige Berufungen sind vom Prozeßgericht erster Instanz zurückzuweisen.“

**Rechtsprechung:** OGH RS0007061: »Die Zurückweisung eines unzulässigen oder verspäteten Rechtsmittels durch das Erstgericht dient im allgemeinen der Vereinfachung der Sache und auch dazu, den höheren Instanzen Arbeit zu ersparen.« Der Rechtssatz fährt fort, bei vollkommen uneinsichtigen Personen sei es zweckmäßig, auch ein unzulässiges oder verspätetes Rechtsmittel der höheren Instanz vorzulegen.

**Modell:** `zurueckweisungDurchErstgericht` folgt dem Wortlaut (zwingend: ‚sind zurückzuweisen‘); `vorlageUnzulaessigerBerufungZweckmaessig` führt die Ausnahme des Rechtssatzes als eigene Definition mit der Eingabe ‚vollkommen uneinsichtig‘ ohne Voreinstellung. Der Satz `zurueckweisung_und_vorlage_nebeneinander` zeigt, dass beide bei einer verspäteten Berufung eines uneinsichtigen Berufungswerbers zugleich `besteht` liefern; das Modell löst das nicht auf.

### Selbststattgabe gegen ein Versäumungsurteil und Kostenentscheidung
**Art:** Einschränkung

**Wortlaut:** § 469 Abs 3 Satz 2 ZPO (`NOR40124581`): „Gegen die Entscheidung ist ein Rechtsmittel nicht zulässig.“

**Rechtsprechung:** Zweite Instanz (Oberlandesgericht) RW0000867: »Die Unanfechtbarkeit des Beschlusses, mit dem das Erstgericht der Berufung nach § 469 Abs 3 ZPO selbst stattgibt, erfasst nicht die darin aufgenommene Kostenentscheidung.«

**Modell:** `rechtsmittelGegenSelbststattgabe` gibt für die Entscheidung `ausgeschlossen`, ohne die Kostenentscheidung zu unterscheiden; `rechtsmittelGegenSelbststattgabeNachRW` unterscheidet sie und sagt zur Kostenentscheidung nur, dass Abs 3 Satz 2 sie nicht ausschließt (‚nicht geregelt‘). Der Rechtssatz stammt von einem Gericht zweiter Instanz und bindet das Modell nicht; der Satz `kostenentscheidung_wortlaut_und_rw` zeigt den Unterschied.

### Z 4: Berufung gegen ein Versäumungsurteil, die die Versäumung bestreitet
**Art:** Ergänzung

**Wortlaut:** § 471 Z 4 ZPO (`NOR40172761`): „wenn sich die Berufung gegen ein wegen Säumnis einer Partei gefälltes Urtheil darauf gründet, daß eine Versäumung nicht vorliege;“

**Rechtsprechung:** Zweite Instanz (Oberlandesgericht) RI0100227: »Die weite Formulierung des § 471 Z 4 ZPO umfasst nicht nur die Fälle, in denen ein Versäumungsurteil wegen Nichtigkeit im Sinn des § 477 Abs 1 Z 4 und Z 5 ZPO bekämpft wird, sondern auch jene, in denen die Ursache für die unterstellte Säumnis das Ergebnis eines Verfahrensmangels oder einer unrichtigen rechtlichen Beurteilung ist, zB wenn die materiellen Voraussetzungen für die Fällung eines Versäumungsurteils wegen Säumnis bei Erstattung der Klagebeantwortung nicht vorliegen.«

**Modell:** `z4NachWortlaut` liest nur, ob sich die Berufung darauf gründet, dass keine Versäumung vorliege; `z4NachRechtssatz` nimmt den Rechtssatz einer Instanz auf (Eingabe ‚Ursache der unterstellten Säumnis ist ein Verfahrensmangel oder Rechtsfehler‘, ohne Voreinstellung). Der Satz `z4_wortlaut_und_rechtssatz` zeigt einen Fall, in dem der Wortlaut ‚nicht geregelt‘ und der Rechtssatz `besteht` liefert.

### Nachteilige Feststellungen der siegreichen Partei: Bekämpfung schon in der Berufung?
**Art:** Höchstgericht

**Wortlaut:** § 468 Abs 2 Satz 2 ZPO (`NOR40124570`): „Soweit sich der Berufungswerber nicht ausdrücklich auf Feststellungen des Erstgerichts bezieht, ist der Berufungsgegner – vorbehaltlich des § 473a – nicht gehalten, für ihn nachteilige Feststellungen oder zu seinen Lasten vorgefallene Verfahrensfehler mit der Berufungsbeantwortung zu rügen.“

**Rechtsprechung:** OGH RS0042740: »Die siegreiche Partei ist nicht genötigt, in der Berufungsmitteilung oder Berufungsverhandlung die ihr ungünstigen Feststellungen des erstinstanzlichen Verfahrens zu bekämpfen, wenn sie im Revisionsverfahren diese Feststellungen angreifen will.« OGH RS0105645: »Wenn es die im Verfahren erster Instanz siegreiche Partei unterläßt, für ihren Prozeßstandpunkt nachteilige Feststellungen im Berufungsverfahren konkret zu bekämpfen, kann das in einer außerordentlichen Revision nicht mehr nachgeholt werden.«

**Modell:** Beide Rechtssätze betreffen die Revision; ob und wie sie sich zu dem späteren Wortlaut des Abs 2 Satz 2 verhalten, ist hier nicht entschieden. Das Modell bildet die Revision nicht ab. `nichtGehaltenZuRuegen` folgt dem Wortlaut (‚nicht gehalten‘, wenn der Berufungswerber sich nicht ausdrücklich bezieht), `ruegepflichtNachRechtsprechung` der Berufungsrechtsprechung (RS0113473) und lässt die Frage der Nachholung in der Revision offen.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Sinngemäße Anwendung von § 464 Abs 3 (§ 468 Abs 3):** Der Verweis lautet ‚sinngemäß‘; § 464 Abs 3 Satz 1 spricht vom Beginn der Berufungsfrist mit der Zustellung des Bescheids über die Bestellung des Rechtsanwalts und einer schriftlichen Urteilsausfertigung. Für die Berufungsbeantwortung ersetzt das Modell die Urteilsausfertigung durch die Berufungsschrift (`beantwortungsfristBeginn`); der Text sagt das nicht ausdrücklich. Wer die Berufungsschrift nicht verlangt, kommt zu einem früheren Beginn; die Eingabe ist der Zeitpunkt der Zustellung der Berufungsschrift an den Rechtsanwalt.
* **Sinngemäße Anwendung von § 467 Z 4 (§ 468 Abs 3):** Z 4 verlangt für die Berufungsschrift das tatsächliche Vorbringen und die Beweismittel zu den Berufungsgründen; ob und was eine Berufungsbeantwortung entsprechend enthalten muss, sagt der Text nicht. Das Modell führt das als Eingabe ‚Z 4 sinngemäß erfüllt‘.
* **Reichweite von § 471 Z 3:** Der Wortlaut nennt drei Mängel der Berufungsschrift in einer Ziffer; ob das Urteil, der Antrag und die Gründe je für sich zu prüfen sind, folgt erst aus § 474 Abs 2; das Modell führt sie als drei Eingaben.
* **‚Insbesondere‘ in § 472 Abs 1:** Die Aufzählung der Unzulässigkeitsgründe (nicht zustehendes Rechtsmittel, gültiger Verzicht) ist nicht abschließend; das Modell sagt deshalb bei Fehlen beider Gründe nicht, die Berufung sei zulässig (‚nicht geregelt‘).

## Befunde

Das Modul `Berufungsbeantwortung468` bildet §§ 468 bis 473 in Definitionen und Sätzen ab; alle Sätze sind ohne `sorry` bewiesen. Die Befunde im Einzelnen (Eingaben der Wertungen ohne Voreinstellung; Ausgänge: `besteht`, `ausgeschlossen`, ‚nicht geregelt‘, `offen`):

* **Zustellung und Zurückweisung (`zustellung468_beispiele`, `zurueckweisung468_beispiele`, `zurueckweisung_und_vorlage_nebeneinander`, `vermutung468_beispiele`):** Die Berufungsschrift wird bei rechtzeitiger Erhebung zugestellt; verspätete oder mangels Anmeldung unzulässige Berufungen sind zurückzuweisen, ein feststehender Grund schlägt eine offene Wertung des anderen.
* **Berufungsbeantwortung (`beantwortungsfrist468_beispiele`, `beantwortungsfrist_verfahrenshilfe`, `beantwortungsfrist468_hemmung222`, `beantwortungsfristEnde_wie_notfrist`, `beantwortung_rechtzeitig_beispiele`, `beantwortung_verfahrenshilfe_rechtzeitig`, `ruege_beispiele`, `rechtsmittelfunktion_nur_moeglich`, `vorbringen468_beispiele`, `beantwortungserfordernisse_beispiele`, `verstaendigung468_beispiele`):** Die Frist von vier Wochen (28 Tage) endet am letzten Tag, bei einem Ende auf einem freien Tag am nächsten; die Verfahrenshilfe verschiebt den Beginn; ohne ausdrückliche Bezugnahme des Berufungswerbers besteht keine Rügepflicht; neues Vorbringen ist bei sonstigem Ausschluss in der Beantwortung bekanntzugeben.
* **Vorlage (`vorlage468_beispiele`, `vorlage_verfahrenshilfe`, `vorbereitung468_beispiele`, `abschriften_beispiele`, `selbststattgabe_beispiele`, `kostenentscheidung_wortlaut_und_rw`):** Das Erstgericht legt nach Eingang der Beantwortung oder fruchtlosem Fristablauf vor; die Selbststattgabe ist unanfechtbar, nach einem Rechtssatz zweiter Instanz nicht für die Kostenentscheidung.
* **Vorprüfung (`aktenpruefung_beispiele`, `vorlage471_beispiele`, `pruefungsreihenfolge_beispiele`, `z3468_beispiele`, `z4_wortlaut_und_rechtssatz`, `vorlage471_monoton`):** Ein feststehender Grund des § 471 schlägt offene Wertungen; die Zulässigkeit wird vor der Rechtzeitigkeit geprüft. `z3MangelVorhanden` liefert `ja`, wenn der Mangel der Z 3 (Antrag fehlt) vorhanden ist; `nurUnzulaessigeGruende` liefert einen `Ausgang` (`ja` ⇒ `besteht`, `nein` ⇒ ‚nicht geregelt‘, `offen` ⇒ `offen`).
* **Unzulässigkeit (`unzulaessig472_beispiele`, `verzicht468_beispiele`, `kostenzahlung_unerheblich`, `annahme_unerheblich`, `streitgenosse_beispiele`, `streitgenosse_notwendige_bedingung`):** Fehlen der Berechtigung oder gültiger Verzicht machen die Berufung unzulässig; die Annahme des Verzichts durch den Gegner ist keine Bedingung seiner Wirksamkeit (`annahmeKeineBedingungDesVerzichts`: sagt nicht, dass der Verzicht schon deshalb wirksam ist) und die Zahlung der Kosten ist unerheblich; ein Streitgenosse ist nur durch die Entscheidung gegenüber seinem Gegner beschwert (notwendige Bedingung).
* **Entscheidung des Senats (`senat468_beispiele`, `antrag_aendert_nichts`, `erhebungen468_beispiele`):** Bei einem Grund des § 471 entscheidet der Senat ohne Verhandlung, auch bei Antrag auf Verhandlung; die vorgängigen Erhebungen führen nicht zur Umwürdigung unmittelbar aufgenommener Beweise.

**Annahmen:**

* Kodierung: Pflicht oder Befugnis erfüllt = `besteht`, Voraussetzung feststehend verfehlt oder Verbot = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss). ‚Nur‘ in einer Rechtsprechungs- oder Gesetzesstelle nennt eine notwendige Bedingung: Fehlt sie, ist das Ergebnis `ausgeschlossen`; ist sie erfüllt, folgt daraus allein nichts (‚nicht geregelt‘), so bei `streitgenosseBeschwert` (RS0125569).
* Die Notfrist des § 468 Abs 2 ist eine Handlungsfrist nach § 125 Abs 1 und § 126 Abs 2: Sie rechnet ab dem Tag nach der Zustellung, vier Wochen sind 28 Tage, ein Ende auf einen Samstag, Sonntag, Feiertag oder Karfreitag rückt auf den nächsten anderen Tag. Die Notfrist wird nach § 222 ZPO gehemmt (Berufungsverfahren, `Fristberechnung125.notfristEndeTag`): Die Lage (`Notfristlage`: Verfahrensart der Z 1 bis 10 und Berufung gegen ein Versäumungs- oder Anerkenntnisurteil) ist Eingabe, ohne Voreinstellung. Die Verschiebung des Beginns durch einen Antrag auf Beigebung eines Rechtsanwalts (§ 464 Abs 3, nach § 468 Abs 3 sinngemäß) ist in `beantwortungRechtzeitig` und `vorlagePflicht` über `Antrag464` modelliert; ist der Antrag noch nicht entschieden, ist die Rechtzeitigkeit nach dem unverschobenen Fristende `offen`.
* Das Modell prüft die Berufung nicht auf alle Voraussetzungen; jede Funktion bildet die genannte Stelle ab. ‚Erscheint‘ in § 471 Z 1 bis 3 ist eine Wertung der Eingabe.
* Der Rechtssatz RS0006957 (Vermutung der Rechtzeitigkeit gilt nicht bei öffentlicher Urkunde) wird als Ausschluss der Vermutung gelesen, nicht als Aussage über das Ergebnis der Prüfung.

## Mutationstest

`tools/mutiere.py` (-j 2): 141 Mutanten, 128 gültig, 121 getötet, 7 überlebt, 13 ungültig. Sätze ohne brechenden Mutanten (5 von 30): `vorlage471_monoton`, `kostenzahlung_unerheblich`, `annahme_unerheblich`, `senat468_beispiele`, `antrag_aendert_nichts`. Definitionen ohne Killer: keine. Die sieben Überlebenden vertauschen die Argumente von `Wertung.oder` und `Wertung.und` (`zurueckweisungDurchErstgericht`, `einerDerFaelleVorliegt`, `z4NachRechtssatz`, `verzichtLiegtVor`, `berufungUnzulaessig472`) oder von `Bevollmaechtigte34.tagesfristEnde` (`beantwortungsfristEnde`, `beantwortungsfristEndeNachAntrag`; Ereignistag und Tage werden addiert); alle sieben sind gleichwertig, weil die Verknüpfungen kommutativ sind und die Summe von Ereignistag und Tagen gleich bleibt. Ohne gültigen Mutanten des Werkzeugs, deshalb von Hand mutiert (ein Zweig geändert, `ausWertung` gegen `befugnis` getauscht, bei Parametern mit Unterstrich der Parameter wirksam gemacht) und von einem Satz des Moduls gebrochen: `vorlageUnzulaessigerBerufungZweckmaessig` (`zurueckweisung_und_vorlage_nebeneinander`), `rechtsmittelfunktionDerBeantwortung` (`ruege_beispiele`), `vorlageAnBerufungssenat` (`vorlage471_beispiele`, `vorlage471_monoton`), `nurUnzulaessigeGruende` (`z4_wortlaut_und_rechtssatz`), `z4NachWortlaut` (`z4_wortlaut_und_rechtssatz`), `senatEntscheidetOhneVerhandlung` (`senat468_beispiele`, `antrag_aendert_nichts`), `erhebungenAnzuordnen` (`erhebungen468_beispiele`). Die Sätze ohne brechenden Mutanten sind damit gebunden: `kostenzahlung_unerheblich` durch einen Mutanten, der die Kostenzahlung in `verzichtLiegtVor` wirksam macht, `annahme_unerheblich` durch einen, der die Annahme in `annahmeKeineBedingungDesVerzichts` wirksam macht.

**Nachlauf nach dem Review (19. Dezember 2026, `tools/mutiere.py --def streitgenosseBeschwert --def rechtsmittelfunktionDerBeantwortung --def annahmeKeineBedingungDesVerzichts --def beantwortungRechtzeitig --def vorlagePflicht --def nurUnzulaessigeGruende --def z3MangelVorhanden`, `-j 2`):** Diese Definitionen wurden nach dem Review geändert („nur“ als notwendige Bedingung, Eingabe `zugebilligt`, Verfahrenshilfe über `Antrag464`, `nurUnzulaessigeGruende` mit Ausgang, `z3MangelVorhanden` umbenannt): 25 Mutanten, 19 gültig, 19 getötet, 0 überlebt, 6 ungültig (Fehler in einer Definition; zählen nicht). Ohne gültigen Mutanten des Werkzeugs blieben `rechtsmittelfunktionDerBeantwortung` und `nurUnzulaessigeGruende`; Handmutanten (alle gültig und getötet): `rechtsmittelfunktionDerBeantwortung`: Tatsachen auf ‚nicht geregelt‘, Verfahrensmangel auf `besteht`, Feststellungsmangel auf `ausgeschlossen`, rechtliche Beurteilung auf ‚nicht geregelt‘: brechen `ruege_beispiele`. `nurUnzulaessigeGruende`: Wertung verneint, oder immer `besteht`: bricht `z4_wortlaut_und_rechtssatz`.

**Nachlauf nach dem Fix zum Review (19. Dezember 2026, `tools/mutiere.py --def beantwortungsfristEnde --def beantwortungsfristBeginn --def beantwortungsfristEndeNachAntrag --def beantwortungRechtzeitig --def vorlagePflicht`, `-j 2`):** Die Fristen rechnen seitdem über `Fristberechnung125.notfristEndeTag` (Hemmung nach § 222 mit der Lage `l`): 41 Mutanten, 29 gültig, 29 getötet, 0 überlebt, 12 ungültig (Fehler in einer Definition). Die früheren gleichwertigen Überlebenden (vertauschte Summanden von `tagesfristEnde` in `beantwortungsfristEnde` und `beantwortungsfristEndeNachAntrag`) gibt es nicht mehr. Die Mutanten der Hemmung bricht `beantwortungsfrist468_hemmung222`.

## Nicht modelliert

Nicht abgebildet sind der Inhalt der Erledigungen, die das Erstgericht vor der Vorlage zu treffen hat (§ 469 Abs 1 Satz 2, nur die Pflicht), die Auswahl der Beweismittel bei Erhebungen (§ 473 Abs 2: der Text lässt dem Senat die Wahl zwischen eigener Durchführung, beauftragtem Richter und Prozessgericht erster Instanz), die Revisionsrechtsprechung zur Rügepflicht des Revisionsgegners (RS0142770, RS0119339, RS0041806, RS0042740, RS0105645), die Rechtsmittelverzichte namens Minderjähriger und beschränkt Entmündigter (RS0049127, RS0049083; Begriffe früherer Rechtslage, nicht geprüft), die Zustellfrage (RS0041893), das Verfahren nach EO (RS0108945) und die Geschäftsverteilung (RS0041872). Die Sonderfälle der Berufungsbeantwortung nach § 473a stehen im Modul `Berufungsmitteilung473a`.


Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 468 bis 473 ZPO, OGH RS0119592, RS0041812, RS0006957, RS0007061, RS0006965, RS0041846, RS0042235, RS0041861, RS0041889, RS0041831, RS0041891 | `zurueckweisung468_beispiele`, `beantwortungsfrist468_beispiele`, `ruege_beispiele`, `selbststattgabe_beispiele`, `vorlage471_beispiele`, `unzulaessig472_beispiele`, `senat468_beispiele`

namespace AustrianLawLean.ZPO.Berufungsbeantwortung468

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Fristberechnung125 (Notfristlage notfristEndeTag)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)

/-! ## Zustellung der Berufungsschrift und Zurückweisung (§ 468 Abs 1) -/

/-- **§ 468 Abs 1 Satz 1:** Im Falle rechtzeitiger Erhebung der Berufung wird die Berufungsschrift dem Gegner des Berufungswerbers unter Bekanntgabe des Berufungsgerichts zugestellt: `besteht`, wenn die Berufung rechtzeitig erhoben wurde; für die verspätet erhobene regelt Satz 1 nichts (‚nicht geregelt‘, dort ordnet Satz 2 die Zurückweisung an).
    * @key p468/abs1/satz1 -/
def berufungsschriftZuzustellen (rechtzeitigErhoben : Bool) : Ausgang :=
  if rechtzeitigErhoben then .besteht else .nichtGeregelt

/-- Ob eine Berufung mangels rechtzeitiger Anmeldung unzulässig ist, sagt `Berufung461.berufungNachAnmeldungErhebbar`: `ausgeschlossen` heißt unzulässig (`ja`), `offen` bleibt `offen`, jeder andere Ausgang ist nicht ‚mangels Anmeldung unzulässig‘ (`nein`).
    * Keine Stelle des Gesetzes; Verbindung zu § 461 Abs 2. -/
def unzulaessigMangelsAnmeldung : Ausgang → Wertung
  | .ausgeschlossen => .ja
  | .offen => .offen
  | .besteht => .nein
  | .nichtGeregelt => .nein

/-- **§ 468 Abs 1 Satz 2:** Verspätet erhobene Berufungen und mangels rechtzeitiger Anmeldung unzulässige Berufungen sind vom Prozessgericht erster Instanz zurückzuweisen: `besteht` (Pflicht zur Zurückweisung), wenn einer der beiden Gründe feststeht, auch bei offenem anderen; sind beide ausgeschlossen, regelt Satz 2 nichts (‚nicht geregelt‘); sonst `offen`. `anmeldung` ist der Ausgang von `Berufung461.berufungNachAnmeldungErhebbar`.
    * @key p468/abs1/satz2 -/
def zurueckweisungDurchErstgericht (verspaetet : Wertung) (anmeldung : Ausgang) : Ausgang :=
  Ausgang.ausWertung (Wertung.oder verspaetet (unzulaessigMangelsAnmeldung anmeldung))

/-- Das Erstgericht kann ein unzulässiges oder verspätetes Rechtsmittel der höheren Instanz vorlegen, wenn die Zurückweisung bei vollkommen uneinsichtigen Personen nur Verzögerung und Leerlauf brächte (OGH RS0007061: ‚zweckmäßig‘): `besteht`, wenn die Person vollkommen uneinsichtig ist, `offen`, wenn das offen ist, sonst regelt der Rechtssatz nichts (‚nicht geregelt‘). Spannung zu Satz 2: Der Wortlaut ordnet die Zurückweisung zwingend an.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 468 Abs 1 Satz 2. -/
def vorlageUnzulaessigerBerufungZweckmaessig (vollkommenUneinsichtig : Wertung) : Ausgang :=
  Ausgang.ausWertung vollkommenUneinsichtig

/-- Die Vermutung der Rechtzeitigkeit (OGH RS0006965): Das Rechtsmittel ist entgegenzunehmen und sachlich zu erledigen, solange die Verspätung nicht durch die Aktenlage eindeutig ausgewiesen ist. Sie gilt nicht, wenn bereits eine öffentliche Urkunde (etwa ein Rückschein) vorliegt, die zunächst vollen Beweis macht (RS0006957: `ausgeschlossen`, der Berufungswerber muss den Gegenbeweis führen); ist die Verspätung durch die Aktenlage eindeutig ausgewiesen, sagt der Rechtssatz nichts (‚nicht geregelt‘); sonst `besteht` die Vermutung.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 468 Abs 1 Satz 2. -/
def vermutungDerRechtzeitigkeit (oeffentlicheUrkundeLiegtVor verspaetungEindeutigAusgewiesen : Bool) : Ausgang :=
  if oeffentlicheUrkundeLiegtVor then .ausgeschlossen
  else if verspaetungEindeutigAusgewiesen then .nichtGeregelt
  else .besteht

/-! ## Berufungsbeantwortung: Frist und Beginn (§ 468 Abs 2 Satz 1, Abs 3 iVm § 464 Abs 3) -/

/-- Das Ende der Notfrist für die Berufungsbeantwortung: vier Wochen (28 Tage) nach der Zustellung der Berufungsschrift (der Zustellungstag zählt nicht mit; fällt das Ende auf einen Samstag, Sonntag, Feiertag oder Karfreitag, endet sie am nächsten anderen Tag), mit der Hemmung nach § 222 in den Fällen des Abs 1 und ohne sie in den Ausnahmen des Abs 2 (`Fristberechnung125.notfristEndeTag` mit der Lage `l`).
    * @key p468/abs2/satz1 -/
def beantwortungsfristEnde (k : Fristkalender) (l : Notfristlage) (zustellungDerBerufungsschrift : Tag) : Tag :=
  notfristEndeTag k .berufung l zustellungDerBerufungsschrift 28

/-- Der Stand eines Antrags auf Beigebung eines Rechtsanwalts, der innerhalb der Frist gestellt wurde (§ 464 Abs 3, nach § 468 Abs 3 sinngemäß). -/
inductive Antrag464 where
  /-- Kein Antrag auf Beigebung eines Rechtsanwalts. -/
  | keiner
  /-- Antrag gestellt am angegebenen Tag, über den noch nicht entschieden ist. -/
  | gestelltUnentschieden (tag : Tag)
  /-- Antrag gestellt, ein Rechtsanwalt beigegeben: Bescheid über die Bestellung und Berufungsschrift an den Rechtsanwalt zugestellt an den angegebenen Tagen. -/
  | gestelltBeigegeben (tag bescheidZugestellt berufungsschriftAnAnwaltZugestellt : Tag)
  /-- Antrag gestellt und abgewiesen: Rechtskraft des abweisenden Beschlusses am angegebenen Tag. -/
  | gestelltAbgewiesen (tag beschlussRechtskraeftig : Tag)
  deriving DecidableEq, Repr

/-- **§ 468 Abs 3 mit § 464 Abs 3:** Beginn der Notfrist nach Verfahrenshilfe-Antrag, sinngemäß für die Berufungsbeantwortung. Ein innerhalb der Frist (`beantwortungsfristEnde`) gestellter Antrag verschiebt den Beginn: bei Beigebung auf die Zustellung des Bescheids und der Berufungsschrift an den Rechtsanwalt (der spätere der beiden Tage), bei Abweisung auf die Rechtskraft des abweisenden Beschlusses; solange nicht entschieden ist, steht der Beginn nicht fest (`none`). Ohne Antrag oder bei verspätetem Antrag bleibt es bei der Zustellung der Berufungsschrift (§ 468 Abs 2 Satz 1).
    * @key p468/abs3 -/
def beantwortungsfristBeginn (k : Fristkalender) (l : Notfristlage) (zustellungDerBerufungsschrift : Tag) : Antrag464 → Option Tag
  | .keiner => some zustellungDerBerufungsschrift
  | .gestelltUnentschieden t =>
      if t ≤ beantwortungsfristEnde k l zustellungDerBerufungsschrift then none else some zustellungDerBerufungsschrift
  | .gestelltBeigegeben t bescheid anwalt =>
      if t ≤ beantwortungsfristEnde k l zustellungDerBerufungsschrift then some (max bescheid anwalt) else some zustellungDerBerufungsschrift
  | .gestelltAbgewiesen t rechtskraft =>
      if t ≤ beantwortungsfristEnde k l zustellungDerBerufungsschrift then some rechtskraft else some zustellungDerBerufungsschrift

/-- Das Ende der Notfrist für die Berufungsbeantwortung unter Berücksichtigung der Verfahrenshilfe (`beantwortungsfristBeginn`); `none`, solange der Beginn nicht feststeht.
    * @key p468/abs2/satz1 -/
def beantwortungsfristEndeNachAntrag (k : Fristkalender) (l : Notfristlage) (zustellungDerBerufungsschrift : Tag) (a : Antrag464) : Option Tag :=
  (beantwortungsfristBeginn k l zustellungDerBerufungsschrift a).map fun b => notfristEndeTag k .berufung l b 28

/-- **§ 468 Abs 2 Satz 1 (mit § 468 Abs 3 und § 464 Abs 3):** Der Berufungsgegner kann binnen der Notfrist eine Berufungsbeantwortung einbringen: `besteht`, wenn sie vom Zustellungstag an bis einschließlich zum Fristende eingebracht wird, `ausgeschlossen` danach; vor der Zustellung regelt Satz 1 nichts (‚nicht geregelt‘). Das Fristende berücksichtigt die Verschiebung durch einen Antrag auf Beigebung eines Rechtsanwalts (`Antrag464`, `beantwortungsfristEndeNachAntrag`): Ist der Beginn noch nicht bestimmt (Antrag unentschieden), ist eine nach dem unverschobenen Fristende eingebrachte Beantwortung `offen`, eine bis dahin eingebrachte `besteht`.
    * @key p468/abs2/satz1 -/
def beantwortungRechtzeitig (k : Fristkalender) (l : Notfristlage) (zustellungDerBerufungsschrift einbringung : Tag) (a : Antrag464) : Ausgang :=
  if einbringung < zustellungDerBerufungsschrift then .nichtGeregelt
  else match beantwortungsfristEndeNachAntrag k l zustellungDerBerufungsschrift a with
    | none => if einbringung ≤ beantwortungsfristEnde k l zustellungDerBerufungsschrift then .besteht else .offen
    | some ende => if einbringung ≤ ende then .besteht else .ausgeschlossen

/-! ## Berufungsbeantwortung: Rügeobliegenheit, neues Vorbringen, Erfordernisse (§ 468 Abs 2 Satz 2 und 3, Abs 3 und 4) -/

/-- Wogegen sich eine Rüge richtet (§ 468 Abs 2 Satz 2 mit § 473a). -/
inductive Gegenstand468 where
  /-- Unrichtige Tatsachenfeststellung oder Beweiswürdigung. -/
  | tatsachenfeststellung
  /-- Ein primärer Verfahrensmangel erster Instanz. -/
  | verfahrensmangel
  /-- Ein Feststellungsmangel (fehlende Feststellungen). -/
  | feststellungsmangel
  /-- Die rechtliche Beurteilung des Erstgerichts. -/
  | rechtlicheBeurteilung
  deriving DecidableEq, Repr

/-- **§ 468 Abs 2 Satz 2 (Wortlaut):** Soweit sich der Berufungswerber nicht ausdrücklich auf Feststellungen des Erstgerichts bezieht, ist der Berufungsgegner – vorbehaltlich des § 473a – nicht gehalten, für ihn nachteilige Feststellungen oder Verfahrensfehler mit der Berufungsbeantwortung zu rügen: `besteht` (die Entbindung), wenn der Berufungswerber sich nicht ausdrücklich bezieht; bezieht er sich ausdrücklich, sagt Satz 2 nichts (‚nicht geregelt‘, kein Umkehrschluss auf eine Pflicht).
    * @key p468/abs2/satz2 -/
def nichtGehaltenZuRuegen (berufungswerberBeziehtSichAusdruecklich : Bool) : Ausgang :=
  if berufungswerberBeziehtSichAusdruecklich then .nichtGeregelt else .besteht

/-- Die Rügepflicht des Berufungsgegners nach der Rechtsprechung zur Berufung (OGH RS0113473: ausdrückliche Bezugnahme des Berufungswerbers in Tatsachen- und Beweisrüge löst die Rügepflicht in der Berufungsbeantwortung aus) und zum Anwendungsbereich (RS0115460, RS0115672: nur primäre Verfahrensmängel und unrichtige Tatsachenfeststellungen, nicht Feststellungsmängel); für Verfahrensmängel stützt sich die Rügepflicht außerdem auf den Rechtssatz zweiter Instanz LG St. Pölten RSP0000069 (bindet das Modell nicht): `besteht` bei ausdrücklicher Bezugnahme zu Tatsachenfeststellung oder Verfahrensmangel; `ausgeschlossen` bei Feststellungsmangel oder ohne ausdrückliche Bezugnahme; für die rechtliche Beurteilung regeln die Rechtssätze nichts (‚nicht geregelt‘).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 468 Abs 2 Satz 2 (mit § 473a). -/
def ruegepflichtNachRechtsprechung (g : Gegenstand468) (berufungswerberBeziehtSichAusdruecklich : Bool) : Ausgang :=
  match g with
  | .feststellungsmangel => .ausgeschlossen
  | .rechtlicheBeurteilung => .nichtGeregelt
  | .tatsachenfeststellung => if berufungswerberBeziehtSichAusdruecklich then .besteht else .ausgeschlossen
  | .verfahrensmangel => if berufungswerberBeziehtSichAusdruecklich then .besteht else .ausgeschlossen

/-- Der Berufungsbeantwortung kann, ‚wenn überhaupt, nur eingeschränkt‘ Rechtsmittelfunktion zugebilligt werden, ‚lediglich‘ zu Tatsachenfeststellungen, Beweiswürdigung und Verfahrensmängeln erster Instanz (OGH RS0119592). Der Rechtssatz sagt ‚kann‘ und ‚wenn überhaupt‘: Er räumt die Möglichkeit ein, ordnet aber nicht an, dass die Funktion besteht. Für Tatsachenfeststellung und Verfahrensmangel ist deshalb die Wertung `zugebilligt` (Eingabe, ob und wie weit das Gericht im Einzelfall Rechtsmittelfunktion zubilligt) maßgeblich (`ja`: `besteht`, `nein`: ‚nicht geregelt‘, `offen`: `offen`); eine eigenständige Bekämpfung rechtlicher Gründe wird nicht eröffnet (`ausgeschlossen`, was die Eingabe auch sagt); zum Feststellungsmangel sagt der Rechtssatz nichts (‚nicht geregelt‘).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 468 Abs 2. -/
def rechtsmittelfunktionDerBeantwortung (g : Gegenstand468) (zugebilligt : Wertung) : Ausgang :=
  match g with
  | .tatsachenfeststellung => Ausgang.ausWertung zugebilligt
  | .verfahrensmangel => Ausgang.ausWertung zugebilligt
  | .feststellungsmangel => .nichtGeregelt
  | .rechtlicheBeurteilung => .ausgeschlossen

/-- **§ 468 Abs 2 Satz 3:** Will der Berufungsgegner zur Widerlegung der Berufungsgründe neue, im bisherigen Verfahren nicht vorgebrachte Umstände und Beweise benützen, hat er das Vorbringen bei sonstigem Ausschluss in der Berufungsbeantwortung bekanntzugeben. Die Vorschrift gilt nur für Vorbringen, das die Berufungsgründe widerlegen soll, nicht für die Ansprüche und Gegenansprüche als solche (OGH RS0041812). `dientDerWiderlegung` ist eine Wertung der Eingabe: bei `nein` regelt Satz 3 nichts (‚nicht geregelt‘), bei `ja` ist das Vorbringen zulässig (`besteht`), wenn es in der Beantwortung bekanntgegeben ist, sonst `ausgeschlossen`; bei `offen` bleibt der Ausgang `offen`.
    * @key p468/abs2/satz3 -/
def neuesVorbringenDesBerufungsgegners (inBeantwortungBekanntgegeben : Bool) (dientDerWiderlegung : Wertung) : Ausgang :=
  match dientDerWiderlegung with
  | .nein => .nichtGeregelt
  | .offen => .offen
  | .ja => if inBeantwortungBekanntgegeben then .besteht else .ausgeschlossen

/-- **§ 468 Abs 3 (mit § 467 Z 4 und 5):** Auf die Berufungsbeantwortung sind § 467 Z 4 (tatsächliches Vorbringen und Beweismittel) und Z 5 (Unterschrift eines Rechtsanwalts) sinngemäß anzuwenden. Fehlt die Unterschrift eines Rechtsanwalts (eine Tatsache), ist die Beantwortung mangelhaft (`ausgeschlossen`); sonst entscheidet die Wertung `z4SinngemaessErfuellt`, ob Z 4 sinngemäß erfüllt ist (`ja` ⇒ `besteht`, `nein` ⇒ `ausgeschlossen`, `offen` ⇒ `offen`); sie ist eine Eingabe ohne Voreinstellung (Wortlautfrage zur sinngemäßen Anwendung).
    * @key p468/abs3 -/
def beantwortungErfuellt (unterschriftEinesRechtsanwalts : Bool) (z4SinngemaessErfuellt : Wertung) : Ausgang :=
  Berufung461.ausgangDerBerufungsschrift unterschriftEinesRechtsanwalts z4SinngemaessErfuellt

/-- **§ 468 Abs 4:** Von der Einbringung der Berufungsbeantwortung ist der Berufungswerber durch Übersendung einer Ausfertigung zu verständigen: `besteht`, wenn eine Beantwortung eingebracht wurde; sonst regelt Abs 4 nichts (‚nicht geregelt‘).
    * @key p468/abs4 -/
def verstaendigungDesBerufungswerbers (beantwortungEingebracht : Bool) : Ausgang :=
  if beantwortungEingebracht then .besteht else .nichtGeregelt

/-! ## Vorlage an das Berufungsgericht (§ 469) -/

/-- **§ 469 Abs 1 Satz 1:** Nach rechtzeitigem Einlangen der Berufungsbeantwortung oder nach fruchtlosem Ablauf der Frist hat das Prozessgericht erster Instanz die Berufungsschrift, die Beantwortung und die Prozessakten samt Zustellnachweisen vorzulegen: `besteht`, wenn die Beantwortung bis einschließlich Fristende eingelangt ist (`eingang`) oder die Frist am Tag `heute` fruchtlos abgelaufen ist (`heute` nach dem Fristende, auch bei verspäteter Beantwortung); sonst regelt Satz 1 nichts (‚nicht geregelt‘: die Frist läuft noch). Das Fristende berücksichtigt die Verschiebung durch einen Antrag auf Beigebung eines Rechtsanwalts (`Antrag464`, `beantwortungsfristEndeNachAntrag`); ist der Beginn der Frist noch nicht bestimmt (Antrag unentschieden) und `heute` nach dem unverschobenen Fristende, ist die Pflicht `offen`.
    * @key p469/abs1/satz1 -/
def vorlagePflicht (k : Fristkalender) (l : Notfristlage) (zustellungDerBerufungsschrift : Tag) (eingang : Option Tag) (heute : Tag) (a : Antrag464) : Ausgang :=
  match beantwortungsfristEndeNachAntrag k l zustellungDerBerufungsschrift a with
  | some ende =>
      let rechtzeitigEingelangt := match eingang with
        | some t => decide (t ≤ ende)
        | none => false
      if rechtzeitigEingelangt || ende < heute then .besteht else .nichtGeregelt
  | none =>
      let ende0 := beantwortungsfristEnde k l zustellungDerBerufungsschrift
      let rechtzeitigEingelangt := match eingang with
        | some t => decide (t ≤ ende0)
        | none => false
      if rechtzeitigEingelangt then .besteht else if ende0 < heute then .offen else .nichtGeregelt

/-- **§ 469 Abs 1 Satz 2:** Gibt der Inhalt der Berufungsschrift oder der Beantwortung zu einer Erledigung des Prozessgerichts erster Instanz Anlass, ist sie vor der Vorlage zu treffen, und werden Zustellmängel behauptet, sind vorher die notwendigen Erhebungen durchzuführen: `besteht` (Pflicht, vorher zu handeln), wenn einer der beiden Anlässe vorliegt; sonst ‚nicht geregelt‘.
    * @key p469/abs1/satz2 -/
def erledigungVorVorlage (anlassZuErledigung zustellmaengelBehauptet : Bool) : Ausgang :=
  if anlassZuErledigung || zustellmaengelBehauptet then .besteht else .nichtGeregelt

/-- Bei Formmängeln der Rechtsmittelschrift nimmt das Erstgericht vor der Vorlage allenfalls erforderliche Verbesserungsversuche vor (OGH RS0116288, für das Exekutionsverfahren über § 78 EO analog; hier als Hinweis auf die Anwendung von Abs 1 gelesen): `besteht` bei einem Formmangel, sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 469 Abs 1. -/
def verbesserungsversuchVorVorlage (formmangel : Bool) : Ausgang :=
  if formmangel then .besteht else .nichtGeregelt

/-- Findet das Erstgericht den Antrag des Berufungsgegners, das Rechtsmittel als verspätet zurückzuweisen, unbegründet, legt es den Akt vor, ohne den Antrag zu erledigen (OGH RS0041849): `besteht` dann, sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 469 Abs 1. -/
def vorlageOhneErledigungDesVerspaetungsantrags (antragDesBerufungsgegners erstgerichtFindetUnbegruendet : Bool) : Ausgang :=
  if antragDesBerufungsgegners && erstgerichtFindetUnbegruendet then .besteht else .nichtGeregelt

/-- Entzug des Parteiengehörs durch ungesetzlichen Vorgang (OGH RS0041846): `besteht`, wenn die Berufungsbeantwortung dem Berufungsgericht nicht vorgelegt wurde und mangels Berufungsverhandlung die Partei ihr Vorbringen nicht vortragen konnte; sonst regelt der Rechtssatz nichts (‚nicht geregelt‘). Er knüpft an den Nichtigkeitsgrund des § 477 Abs 1 Z 4 an.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 469 Abs 1. -/
def parteiengehoerEntzogenDurchNichtvorlage (beantwortungNichtVorgelegt keineBerufungsverhandlung : Bool) : Ausgang :=
  if beantwortungNichtVorgelegt && keineBerufungsverhandlung then .besteht else .nichtGeregelt

/-- **§ 469 Abs 2:** Wurde der Rechtsstreit durch das angefochtene Urteil nicht vollständig erledigt und soll die Verhandlung über die unerledigten Punkte während des Berufungsverfahrens fortgesetzt werden, sind dem Berufungsgericht amtliche Abschriften der auf den Berufungsgegenstand bezüglichen Teile der Prozessakten vorzulegen, die zugleich für das Verfahren erster Instanz benötigt werden: `besteht` bei beidem, sonst ‚nicht geregelt‘.
    * @key p469/abs2 -/
def aktenabschriftenVorzulegen (nichtVollstaendigErledigt verhandlungWirdFortgesetzt : Bool) : Ausgang :=
  if nichtVollstaendigErledigt && verhandlungWirdFortgesetzt then .besteht else .nichtGeregelt

/-- **§ 469 Abs 3 Satz 1:** Richtet sich eine auf den Nichtigkeitsgrund des § 477 Abs 1 Z 4 gestützte Berufung gegen ein Versäumungsurteil (§ 396), kann das Gericht, dessen Urteil angefochten wird, der Berufung selbst stattgeben: `besteht` (Befugnis), wenn beides zutrifft; sonst ‚nicht geregelt‘.
    * @key p469/abs3/satz1 -/
def selbststattgabeBefugt (berufungGegenVersaeumungsurteil gestuetztAufNichtigkeitNach477Z4 : Bool) : Ausgang :=
  if berufungGegenVersaeumungsurteil && gestuetztAufNichtigkeitNach477Z4 then .besteht else .nichtGeregelt

/-- **§ 469 Abs 3 Satz 2:** Gegen die Entscheidung des Gerichts, das der Berufung selbst stattgegeben hat, ist ein Rechtsmittel nicht zulässig: `ausgeschlossen`; ohne Selbststattgabe regelt die Vorschrift nichts (‚nicht geregelt‘). Der Wortlaut unterscheidet die Kostenentscheidung nicht (Spannung zu OGH-Rechtssatz zweiter Instanz, `rechtsmittelGegenSelbststattgabeNachRW`).
    * @key p469/abs3/satz2 -/
def rechtsmittelGegenSelbststattgabe (selbststattgabe : Bool) : Ausgang :=
  if selbststattgabe then .ausgeschlossen else .nichtGeregelt

/-- Nach einem Rechtssatz zweiter Instanz (RW0000867) erfasst die Unanfechtbarkeit nicht die in den Beschluss aufgenommene Kostenentscheidung: Für sie sagt Abs 3 Satz 2 nichts (‚nicht geregelt‘); für die übrige Entscheidung `ausgeschlossen`; ohne Selbststattgabe ‚nicht geregelt‘. Der Rechtssatz stammt von einem Gericht zweiter Instanz und ist keine Aussage des Wortlauts.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 469 Abs 3 Satz 2. -/
def rechtsmittelGegenSelbststattgabeNachRW (selbststattgabe betrifftKostenentscheidung : Bool) : Ausgang :=
  if selbststattgabe && !betrifftKostenentscheidung then .ausgeschlossen else .nichtGeregelt

/-! ## Prüfung der Berufungsakten (§ 470) -/

/-- **§ 470:** Nach dem Einlangen der Berufungsakten beim Berufungsgericht hat der mit den Verrichtungen eines Vorsitzenden des Berufungssenats betraute Richter die Berufungsakten zu prüfen: `besteht` (Pflicht), wenn die Akten eingelangt sind; sonst ‚nicht geregelt‘.
    * @key p470/t1 -/
def aktenpruefungDurchVorsitzenden (berufungsaktenEingelangt : Bool) : Ausgang :=
  if berufungsaktenEingelangt then .besteht else .nichtGeregelt

/-! ## Vorlage an den Berufungssenat ohne Tagsatzung (§ 471) -/

/-- Die Fälle des § 471 Z 1 bis 7, als Wertungen des prüfenden Richters (‚erscheint‘, ‚wird angefochten‘) ohne Voreinstellung. -/
structure Vorlagegruende471 where
  /-- Z 1: Das Berufungsgericht erscheint zur Entscheidung nicht zuständig. -/
  z1ZustaendigkeitFehlt : Wertung
  /-- Z 2: Die Berufung erscheint als gesetzlich unzulässig oder nicht in der gesetzlichen Frist erhoben. -/
  z2UnzulaessigOderVerspaetet : Wertung
  /-- Z 3: Das Urteil ist in der Berufungsschrift nicht angegeben. -/
  z3UrteilNichtAngegeben : Wertung
  /-- Z 3: Die Berufungsschrift enthält keinen oder keinen bestimmten Berufungsantrag. -/
  z3AntragFehlt : Wertung
  /-- Z 3: Die Berufungsgründe sind weder ausdrücklich noch durch deutliche Hinweisung einzeln angeführt. -/
  z3GruendeFehlen : Wertung
  /-- Z 4: Die Berufung gegen ein Säumnisurteil gründet sich darauf, dass keine Versäumung vorliege. -/
  z4VersaeumungBestritten : Wertung
  /-- Z 5: Das Urteil oder das vorangegangene Verfahren wird als nichtig angefochten. -/
  z5NichtigkeitAngefochten : Wertung
  /-- Z 6: Der Ausspruch über die Einreden nach § 239 Abs 3 Z 1 wird angefochten. -/
  z6EinredeausspruchAngefochten : Wertung
  /-- Z 7: Der Richter ist der Ansicht, das Urteil oder das Verfahren leide an einer nicht geltend gemachten Nichtigkeit. -/
  z7NichtigkeitVonAmtswegen : Wertung

/-- Die Wertung, dass einer der Fälle des § 471 vorliegt (`oder` aller neun Merkmale; ein feststehender Fall schlägt offene).
    * Keine eigene Stelle; fasst Z 1 bis 7 zusammen. -/
def einerDerFaelleVorliegt (l : Vorlagegruende471) : Wertung :=
  Wertung.oder l.z1ZustaendigkeitFehlt (Wertung.oder l.z2UnzulaessigOderVerspaetet
    (Wertung.oder l.z3UrteilNichtAngegeben (Wertung.oder l.z3AntragFehlt (Wertung.oder l.z3GruendeFehlen
      (Wertung.oder l.z4VersaeumungBestritten (Wertung.oder l.z5NichtigkeitAngefochten
        (Wertung.oder l.z6EinredeausspruchAngefochten l.z7NichtigkeitVonAmtswegen)))))))

/-- **§ 471 Satz 1 mit Z 1 bis 7:** Auf Grund der Prüfung ist die Berufung, ohne dass zunächst eine Tagsatzung anberaumt würde, vor den Berufungssenat zu bringen, wenn einer der Fälle der Z 1 bis 7 vorliegt: `besteht`; liegt feststehend keiner vor, regelt § 471 nichts (‚nicht geregelt‘; die Anberaumung richtet sich nach § 480); sonst `offen`.
    * @key p471/t1/satz1
    * @key p471/z1
    * @key p471/z2
    * @key p471/z3
    * @key p471/z4
    * @key p471/z5
    * @key p471/z6
    * @key p471/z7 -/
def vorlageAnBerufungssenat (l : Vorlagegruende471) : Ausgang :=
  Ausgang.ausWertung (einerDerFaelleVorliegt l)

/-- Der Mangel der Z 2 nach der Prüfungsreihenfolge (OGH RS0006451: Die Zulässigkeit des Rechtsmittels ist vor der Rechtzeitigkeit zu prüfen). -/
inductive Mangel2 where
  /-- Die Berufung ist gesetzlich unzulässig. -/
  | unzulaessig
  /-- Die Berufung ist zulässig, aber nicht rechtzeitig. -/
  | verspaetet
  /-- Kein Mangel der Z 2. -/
  | keiner
  /-- Der Mangel hängt von einer offenen Wertung ab. -/
  | offen
  deriving DecidableEq, Repr

/-- Der zu nennende Mangel der Z 2: zuerst die Zulässigkeit, dann die Rechtzeitigkeit (RS0006451); ist die Zulässigkeit offen, bleibt der Mangel `offen`, ist sie gegeben und die Rechtzeitigkeit offen, ebenfalls.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 471 Z 2. -/
def pruefungDesMangels (unzulaessig verspaetet : Wertung) : Mangel2 :=
  match unzulaessig with
  | .ja => .unzulaessig
  | .offen => .offen
  | .nein => (match verspaetet with
    | .ja => .verspaetet
    | .nein => .keiner
    | .offen => .offen)

/-- Eine nur aus unzulässigen Rechtsmittelgründen erhobene Berufung ist einer gesetzlich unzulässigen Berufung gleichzustellen (OGH RS0041861): `besteht` (Gleichstellung mit der gesetzlich unzulässigen Berufung, Z 2), wenn nur unzulässige Gründe geltend gemacht sind (Wertung der Eingabe `ja`); `nein` heißt, der Rechtssatz sagt nichts (‚nicht geregelt‘, kein Umkehrschluss: ihr Fehlen macht die Berufung nicht zulässig); `offen` bleibt `offen`.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 471 Z 2. -/
def nurUnzulaessigeGruende (nurUnzulaessigeGruendeGeltendGemacht : Wertung) : Ausgang :=
  Ausgang.ausWertung nurUnzulaessigeGruendeGeltendGemacht

/-- Z 3 mit der Rechtsprechung (der Name sagt, was `ja` bedeutet: `ja` heißt, der Mangel der Z 3 ‚Antrag fehlt‘ ist vorhanden, nicht, dass die Erfordernisse erfüllt sind): Kein allzu strenger Maßstab; der Berufungsantrag muss nicht dem Wortlaut entsprechen, es genügt, wenn sich eindeutig entnehmen lässt, welche Entscheidung angestrebt wird (OGH RS0042235); der Umfang der Anfechtung muss sich aus Antrag und Begründung ergeben (RS0042160). Ein fehlender Antrag wird nicht ergänzt. Die Wertung `z3AntragFehlt` entsteht aus der Eingabe, ob der Antrag gestellt ist (`berufungsantragGestellt`) und ob sich der Umfang eindeutig entnehmen lässt (`umfangEindeutigEntnehmbar`): ohne Antrag `ja`, mit Antrag `nein`, wenn der Umfang eindeutig entnehmbar ist (`ja`), sonst `ja` (`nein`) beziehungsweise `offen`.
    * @key p471/z3 -/
def z3MangelVorhanden (berufungsantragGestellt : Bool) (umfangEindeutigEntnehmbar : Wertung) : Wertung :=
  if !berufungsantragGestellt then .ja
  else Wertung.nicht umfangEindeutigEntnehmbar

/-- Z 4 nach dem Wortlaut: Die Berufung gründet sich darauf, dass keine Versäumung vorliege: `besteht`, wenn das feststeht; bestreitet sie die Versäumung nicht, regelt Z 4 nichts (‚nicht geregelt‘).
    * @key p471/z4 -/
def z4NachWortlaut (versaeumungBestritten : Wertung) : Ausgang :=
  Ausgang.ausWertung versaeumungBestritten

/-- Z 4 nach dem Rechtssatz einer Instanz (RI0100227): erfasst auch den Fall, dass die unterstellte Säumnis Ergebnis eines Verfahrensmangels oder einer unrichtigen rechtlichen Beurteilung ist: `besteht`, wenn die Versäumung bestritten wird oder die Ursache der unterstellten Säumnis ein Verfahrensmangel oder Rechtsfehler ist (`oder`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 471 Z 4. -/
def z4NachRechtssatz (versaeumungBestritten ursacheVerfahrensmangelOderRechtsfehler : Wertung) : Ausgang :=
  Ausgang.ausWertung (Wertung.oder versaeumungBestritten ursacheVerfahrensmangelOderRechtsfehler)

/-- Kein Rekurs gegen die Verwerfung der Berufung nach § 471 Z 4 (OGH RS0041889): `ausgeschlossen`, wenn die Verwerfung auf Z 4 beruht; sonst regelt der Rechtssatz nichts (‚nicht geregelt‘).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 473 Abs 1. -/
def rekursGegenVerwerfungNachZ4 (verwerfungNachZ4 : Bool) : Ausgang :=
  if verwerfungNachZ4 then .ausgeschlossen else .nichtGeregelt

/-! ## Unzulässigkeit wegen fehlender Berechtigung oder Verzichts (§ 472) -/

/-- Liegt ein Rechtsmittelverzicht vor? Er muss ausdrücklich erfolgen (OGH RS0037278: eine bloß schlüssige Erklärung genügt nicht, das Wort ‚Verzicht‘ ist nicht nötig); es genügt, wenn sich aus dem Wortlaut unzweifelhaft ergibt, dass die Partei sich freiwillig ihres Rechts begibt. Die Zahlung der Prozesskosten ist kein Verzicht (RS0037317, Satz `kostenzahlung_unerheblich`). `ja`, wenn ausdrücklich erklärt und unzweifelhaft; `nein`, wenn nicht ausdrücklich; sonst nach der Wertung.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 472 Abs 1. -/
def verzichtLiegtVor (ausdruecklichErklaert : Bool) (unzweifelhaftFreiwilligerVerzicht : Wertung) (_kostenGezahlt : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool ausdruecklichErklaert) unzweifelhaftFreiwilligerVerzicht

/-- Willensmängel bei Abgabe prozessualer Erklärungen sind ohne Bedeutung, auch beim Rechtsmittelverzicht (OGH RS0014756): Der Verzicht bleibt trotz eines Willensmangels wirksam (`besteht`); ohne Willensmangel sagt der Rechtssatz nichts (‚nicht geregelt‘).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 472 Abs 1. -/
def verzichtTrotzWillensmangel (willensmangel : Bool) : Ausgang :=
  if willensmangel then .besteht else .nichtGeregelt

/-- **§ 472 Abs 1:** Unzulässig ist die Berufung insbesondere dann, wenn sie von einer Person eingebracht wurde, der das Rechtsmittel nicht zusteht (`rechtsmittelStehtZu`: `nein`), oder die auf die Berufung gültig verzichtet hat (`gueltigerVerzicht`: `ja`): `besteht` (Unzulässigkeit tritt ein), wenn einer der Gründe feststeht; sind beide ausgeschlossen, sagt Abs 1 nichts (‚nicht geregelt‘: ‚insbesondere‘, die Aufzählung ist nicht abschließend); sonst `offen`.
    * @key p472/abs1 -/
def berufungUnzulaessig472 (rechtsmittelStehtZu gueltigerVerzicht : Wertung) : Ausgang :=
  Ausgang.ausWertung (Wertung.oder (Wertung.nicht rechtsmittelStehtZu) gueltigerVerzicht)

/-- Ein Streitgenosse kann sich nur durch die Entscheidung gegenüber seinem Gegner beschwert erachten, nicht durch die Entscheidung gegenüber den anderen Streitgenossen (OGH RS0125569): ‚nur‘ nennt eine notwendige Bedingung. Betrifft die Entscheidung nicht seinen Gegner, ist die Beschwer `ausgeschlossen`; betrifft sie seinen Gegner, folgt daraus allein keine Beschwer (‚nicht geregelt‘; ob er beschwert ist, hängt davon ab, wie die Entscheidung ihn trifft).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 472 Abs 1. -/
def streitgenosseBeschwert (entscheidungGegenueberSeinemGegner : Bool) : Ausgang :=
  if entscheidungGegenueberSeinemGegner then .nichtGeregelt else .ausgeschlossen

/-- Das Rechtsmittel des streitgenössischen Nebenintervenienten ist zurückzuweisen, wenn die Partei nach Ablauf der Rechtsmittelfrist auf das Rechtsmittel verzichtet hat (OGH RS0035560): `besteht` bei beidem (streitgenössische Nebenintervention, Verzicht nach Fristablauf), sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 472 Abs 1. -/
def nebenintervenientenRechtsmittelZurueckzuweisen (streitgenoessischerNebenintervenient verzichtNachFristablauf : Bool) : Ausgang :=
  if streitgenoessischerNebenintervenient && verzichtNachFristablauf then .besteht else .nichtGeregelt

/-- Die sachliche Erledigung einer verspäteten oder nach ausdrücklichem Verzicht erhobenen Berufung begründet Nichtigkeit (OGH RS0041842): `besteht` bei Erledigung einer verspäteten oder nach Verzicht erhobenen Berufung in der Sache; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 472 Abs 1. -/
def nichtigkeitBeiSachentscheidung (verspaetetOderNachVerzicht sachlichErledigt : Bool) : Ausgang :=
  if verspaetetOderNachVerzicht && sachlichErledigt then .besteht else .nichtGeregelt

/-- **§ 472 Abs 2:** Die Wirksamkeit eines nach Verkündung oder Zustellung des erstrichterlichen Urteils erklärten Verzichts auf das Recht der Berufung ist nicht davon abhängig, dass der Gegner die Verzichtleistung angenommen hat. Der Absatz sagt nur, dass die Annahme keine Bedingung der Wirksamkeit ist, nicht, dass der Verzicht schon deshalb wirksam ist: `besteht` (die Annahme darf fehlen), wenn ein Verzicht nach Verkündung oder Zustellung vorliegt (`verzichtLiegtVor`: `ja`, Wertung, ausdrücklich und unzweifelhaft nach `verzichtLiegtVor`), gleichgültig ob der Gegner angenommen hat; `offen`, wenn offen ist, ob ein Verzicht vorliegt; sonst (kein Verzicht oder keiner nach Verkündung oder Zustellung) regelt Abs 2 nichts (‚nicht geregelt‘). Ob der Verzicht im Übrigen wirksam ist (zum Beispiel Vertretungsbefugnis), sagt Abs 2 nicht.
    * @key p472/abs2 -/
def annahmeKeineBedingungDesVerzichts (verzichtLiegt : Wertung) (nachVerkuendungOderZustellung : Bool) (_gegnerHatAngenommen : Bool) : Ausgang :=
  if nachVerkuendungOderZustellung then Ausgang.ausWertung verzichtLiegt else .nichtGeregelt

/-! ## Entscheidung des Berufungssenats und vorgängige Erhebungen (§ 473) -/

/-- **§ 473 Abs 1 Satz 1 und 2:** In den Fällen des § 471 entscheidet der Berufungssenat über die Berufung in nicht öffentlicher Sitzung und ohne vorhergehende mündliche Verhandlung durch Beschluss: `besteht`, wenn ein Fall des § 471 vorliegt (`vorlage`, Ausgang von `vorlageAnBerufungssenat`), auch wenn die Anberaumung einer Berufungsverhandlung beantragt wurde (OGH RS0041891, Satz `antrag_aendert_nichts`); `offen`, wenn offen ist, ob ein Fall vorliegt; sonst regelt § 473 Abs 1 nichts (‚nicht geregelt‘).
    * @key p473/abs1/satz1
    * @key p473/abs1/satz2 -/
def senatEntscheidetOhneVerhandlung (vorlage : Ausgang) (_verhandlungBeantragt : Bool) : Ausgang :=
  match vorlage with
  | .besteht => .besteht
  | .offen => .offen
  | .ausgeschlossen => .nichtGeregelt
  | .nichtGeregelt => .nichtGeregelt

/-- **§ 473 Abs 2:** Hält der Berufungssenat zur Feststellung der Berufungsgründe oder der Nichtigkeit tatsächliche Aufklärungen oder andere vorgängige Erhebungen für erforderlich, sind sie anzuordnen und entweder vom Senat selbst, durch einen beauftragten Richter oder durch das Prozessgericht erster Instanz durchzuführen: `besteht`, wenn der Senat sie für erforderlich hält (Wertung der Eingabe), `offen`, wenn das offen ist, sonst ‚nicht geregelt‘. Sie bedürfen nicht der Zustimmung der Parteien und keiner kontradiktorischen Verhandlung (OGH RS0041850).
    * @key p473/abs2 -/
def erhebungenAnzuordnen (senatHaeltErhebungenFuerErforderlich : Wertung) : Ausgang :=
  Ausgang.ausWertung senatHaeltErhebungenFuerErforderlich

/-- Die Parteien erhalten Gelegenheit zur Stellungnahme zu den Ergebnissen der Erhebungen, wenn keine mündliche Berufungsverhandlung anberaumt wird (OGH RS0041874; zur Wahrung des rechtlichen Gehörs, RS0041857: Analogie zu § 509 Abs 3 im Rekursverfahren): `besteht` bei Erhebungen ohne Berufungsverhandlung, sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 473 Abs 2. -/
def stellungnahmeZuErhebungen (erhebungenDurchgefuehrt berufungsverhandlungAnberaumt : Bool) : Ausgang :=
  if erhebungenDurchgefuehrt && !berufungsverhandlungAnberaumt then .besteht else .nichtGeregelt

/-- Erhebungen nach Abs 2 führen nicht zu einer Umwürdigung der in erster Instanz unmittelbar aufgenommenen Beweise (OGH RS0041847): `ausgeschlossen`, wenn es um solche Beweise geht; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 473 Abs 2. -/
def umwuerdigungDurchErhebungen (betrifftUnmittelbarAufgenommenenBeweis : Bool) : Ausgang :=
  if betrifftUnmittelbarAufgenommenenBeweis then .ausgeschlossen else .nichtGeregelt

/-- Zur Nichtigkeitsprüfung veranlasste Erhebungen nach Abs 2 sind keine Ergänzung des erstgerichtlichen Verfahrens; für eine Zurückverweisung nach § 496 Abs 1 bleibt kein Raum (OGH RS0041831): `ausgeschlossen`, wenn die Erhebungen der Feststellung der Nichtigkeit dienen; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 473 Abs 2. -/
def zurueckverweisungZurNichtigkeitspruefung (dientDerPruefungDerNichtigkeit : Bool) : Ausgang :=
  if dientDerPruefungDerNichtigkeit then .ausgeschlossen else .nichtGeregelt

/-! ## Sätze -/

def lageKeiner : Vorlagegruende471 :=
  ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩

theorem zustellung468_beispiele :
    berufungsschriftZuzustellen true = .besteht ∧ berufungsschriftZuzustellen false = .nichtGeregelt := by decide

theorem zurueckweisung468_beispiele :
    zurueckweisungDurchErstgericht .ja .besteht = .besteht ∧
    zurueckweisungDurchErstgericht .nein .ausgeschlossen = .besteht ∧
    zurueckweisungDurchErstgericht .nein .besteht = .nichtGeregelt ∧
    zurueckweisungDurchErstgericht .nein .nichtGeregelt = .nichtGeregelt ∧
    zurueckweisungDurchErstgericht .offen .besteht = .offen ∧
    zurueckweisungDurchErstgericht .offen .ausgeschlossen = .besteht ∧
    zurueckweisungDurchErstgericht .nein .offen = .offen := by decide

/-- Der Wortlaut ordnet die Zurückweisung an, der Rechtssatz RS0007061 hält bei einem uneinsichtigen Berufungswerber die Vorlage für zweckmäßig: beide liefern `besteht`; das Modell löst den Gegensatz nicht auf. -/
theorem zurueckweisung_und_vorlage_nebeneinander :
    zurueckweisungDurchErstgericht .ja .besteht = .besteht ∧ vorlageUnzulaessigerBerufungZweckmaessig .ja = .besteht ∧
    vorlageUnzulaessigerBerufungZweckmaessig .nein = .nichtGeregelt ∧ vorlageUnzulaessigerBerufungZweckmaessig .offen = .offen := by decide

theorem vermutung468_beispiele :
    vermutungDerRechtzeitigkeit false false = .besteht ∧ vermutungDerRechtzeitigkeit true false = .ausgeschlossen ∧
    vermutungDerRechtzeitigkeit false true = .nichtGeregelt ∧ vermutungDerRechtzeitigkeit true true = .ausgeschlossen := by decide

/-- Zustellung der Berufungsschrift am 27. 11. 2026: vier Wochen enden am Freitag, 25. 12. (Feiertag); der 26. 12. ist ein Samstag (Feiertag), der 27. 12. ein Sonntag; die Frist endet am Montag, 28. 12. 2026. Zustellung am 3. 12.: Ende am 31. 12. -/
theorem beantwortungsfrist468_beispiele :
    beantwortungsfristEnde kalender2026 .ohneHemmung (tagNr 2026 11 27) = tagNr 2026 12 28 ∧
    beantwortungsfristEnde kalender2026 .ohneHemmung (tagNr 2026 12 3) = tagNr 2026 12 31 ∧
    beantwortungsfristEnde kalender2026 .ohneHemmung (tagNr 2026 12 2) = tagNr 2026 12 30 := by decide

theorem beantwortung_rechtzeitig_beispiele :
    beantwortungRechtzeitig kalender2026 .ohneHemmung (tagNr 2026 11 27) (tagNr 2026 12 28) .keiner = .besteht ∧
    beantwortungRechtzeitig kalender2026 .ohneHemmung (tagNr 2026 11 27) (tagNr 2026 12 29) .keiner = .ausgeschlossen ∧
    beantwortungRechtzeitig kalender2026 .ohneHemmung (tagNr 2026 11 27) (tagNr 2026 11 27) .keiner = .besteht ∧
    beantwortungRechtzeitig kalender2026 .ohneHemmung (tagNr 2026 11 27) (tagNr 2026 11 26) .keiner = .nichtGeregelt := by decide

/-- Verfahrenshilfe (§ 468 Abs 3 mit § 464 Abs 3): Eine am 30. 12. 2026 eingebrachte Beantwortung ist ohne Antrag verspätet (Ende 28. 12.), bei einem am 1. 12. gestellten und am 2. 12. rechtskräftig abgewiesenen Antrag rechtzeitig (neuer Beginn 2. 12., Ende 30. 12.); bei unentschiedenem Antrag ist sie `offen`; eine bis zum 28. 12. eingebrachte ist bei jedem Stand des Antrags rechtzeitig. -/
theorem beantwortung_verfahrenshilfe_rechtzeitig :
    beantwortungRechtzeitig kalender2026 .ohneHemmung (tagNr 2026 11 27) (tagNr 2026 12 30) .keiner = .ausgeschlossen ∧
    beantwortungRechtzeitig kalender2026 .ohneHemmung (tagNr 2026 11 27) (tagNr 2026 12 30) (.gestelltAbgewiesen (tagNr 2026 12 1) (tagNr 2026 12 2)) = .besteht ∧
    beantwortungRechtzeitig kalender2026 .ohneHemmung (tagNr 2026 11 27) (tagNr 2026 12 31) (.gestelltAbgewiesen (tagNr 2026 12 1) (tagNr 2026 12 2)) = .ausgeschlossen ∧
    beantwortungRechtzeitig kalender2026 .ohneHemmung (tagNr 2026 11 27) (tagNr 2026 12 30) (.gestelltUnentschieden (tagNr 2026 12 1)) = .offen ∧
    beantwortungRechtzeitig kalender2026 .ohneHemmung (tagNr 2026 11 27) (tagNr 2026 12 28) (.gestelltUnentschieden (tagNr 2026 12 1)) = .besteht ∧
    beantwortungRechtzeitig kalender2026 .ohneHemmung (tagNr 2026 11 27) (tagNr 2026 12 30) (.gestelltUnentschieden (tagNr 2026 12 29)) = .ausgeschlossen ∧
    beantwortungRechtzeitig kalender2026 .ohneHemmung (tagNr 2026 11 27) (tagNr 2026 12 31) (.gestelltBeigegeben (tagNr 2026 12 1) (tagNr 2026 12 3) (tagNr 2026 12 4)) = .besteht := by decide

/-- Verfahrenshilfe: Ein am letzten Tag der Frist (28. 12.) gestellter Antrag verschiebt den Beginn bei Beigebung auf den späteren Zustellungstag, bei Abweisung auf die Rechtskraft; ein am 29. 12. gestellter Antrag nicht; ein unentschiedener rechtzeitiger Antrag lässt den Beginn offen (`none`). -/
theorem beantwortungsfrist_verfahrenshilfe :
    beantwortungsfristBeginn kalender2026 .ohneHemmung (tagNr 2026 11 27) .keiner = some (tagNr 2026 11 27) ∧
    beantwortungsfristBeginn kalender2026 .ohneHemmung (tagNr 2026 11 27) (.gestelltUnentschieden (tagNr 2026 12 28)) = none ∧
    beantwortungsfristBeginn kalender2026 .ohneHemmung (tagNr 2026 11 27) (.gestelltUnentschieden (tagNr 2026 12 29)) = some (tagNr 2026 11 27) ∧
    beantwortungsfristBeginn kalender2026 .ohneHemmung (tagNr 2026 11 27) (.gestelltBeigegeben (tagNr 2026 12 1) (tagNr 2026 12 10) (tagNr 2026 12 14)) = some (tagNr 2026 12 14) ∧
    beantwortungsfristBeginn kalender2026 .ohneHemmung (tagNr 2026 11 27) (.gestelltBeigegeben (tagNr 2026 12 29) (tagNr 2026 12 30) (tagNr 2026 12 31)) = some (tagNr 2026 11 27) ∧
    beantwortungsfristBeginn kalender2026 .ohneHemmung (tagNr 2026 11 27) (.gestelltAbgewiesen (tagNr 2026 12 1) (tagNr 2026 12 15)) = some (tagNr 2026 12 15) ∧
    beantwortungsfristBeginn kalender2026 .ohneHemmung (tagNr 2026 11 27) (.gestelltBeigegeben (tagNr 2026 12 28) (tagNr 2026 12 30) (tagNr 2026 12 31)) = some (tagNr 2026 12 31) ∧
    beantwortungsfristBeginn kalender2026 .ohneHemmung (tagNr 2026 11 27) (.gestelltAbgewiesen (tagNr 2026 12 28) (tagNr 2026 12 30)) = some (tagNr 2026 12 30) ∧
    beantwortungsfristBeginn kalender2026 .ohneHemmung (tagNr 2026 11 27) (.gestelltAbgewiesen (tagNr 2026 12 29) (tagNr 2026 12 30)) = some (tagNr 2026 11 27) ∧
    beantwortungsfristEndeNachAntrag kalender2026 .ohneHemmung (tagNr 2026 11 27) (.gestelltAbgewiesen (tagNr 2026 12 1) (tagNr 2026 12 2)) = some (tagNr 2026 12 30) ∧
    beantwortungsfristEndeNachAntrag kalender2026 .ohneHemmung (tagNr 2026 11 27) (.gestelltUnentschieden (tagNr 2026 12 1)) = none := by decide

/-- Hemmung nach § 222 (Berufungsverfahren): Zustellung der Berufungsschrift am Mittwoch, 1. Juli 2026: vier Wochen enden rechnerisch am 29. Juli, im
    gewöhnlichen Verfahren verlängert die Notfrist um 34 Tage auf den 1. September; gegen ein Versäumungs- oder Anerkenntnisurteil bleibt es beim 29. Juli.
    Winter: Zustellung am 27. November 2026, im gewöhnlichen Verfahren Ende Freitag, 8. Jänner 2027 (rechnerisch 25. Dezember, plus 14 Tage Hemmung). Eine Beantwortung am 1. September ist im gewöhnlichen Verfahren rechtzeitig, am 2. September nicht. -/
theorem beantwortungsfrist468_hemmung222 :
    beantwortungsfristEnde kalender2026 .gewoehnlich (tagNr 2026 7 1) = tagNr 2026 9 1 ∧
    beantwortungsfristEnde kalender2026 ⟨.sonstige, true⟩ (tagNr 2026 7 1) = tagNr 2026 7 29 ∧
    beantwortungsfristEnde kalender2026 .gewoehnlich (tagNr 2026 11 27) = tagNr 2027 1 8 ∧
    beantwortungRechtzeitig kalender2026 .gewoehnlich (tagNr 2026 7 1) (tagNr 2026 9 1) .keiner = .besteht ∧
    beantwortungRechtzeitig kalender2026 .gewoehnlich (tagNr 2026 7 1) (tagNr 2026 9 2) .keiner = .ausgeschlossen ∧
    beantwortungRechtzeitig kalender2026 ⟨.sonstige, true⟩ (tagNr 2026 7 1) (tagNr 2026 7 30) .keiner = .ausgeschlossen ∧
    beantwortungsfristEndeNachAntrag kalender2026 .gewoehnlich (tagNr 2026 7 1) (.gestelltAbgewiesen (tagNr 2026 8 10) (tagNr 2026 8 25)) =
      some (tagNr 2026 9 22) ∧
    vorlagePflicht kalender2026 .gewoehnlich (tagNr 2026 7 1) none (tagNr 2026 9 1) .keiner = .nichtGeregelt ∧
    vorlagePflicht kalender2026 .gewoehnlich (tagNr 2026 7 1) none (tagNr 2026 9 2) .keiner = .besteht := by
  decide

/-- Brücke zu `Fristberechnung125`: Das Ende der Beantwortungsfrist ist das Ende, das `notfristEndeImVerfahren` für das Berufungsverfahren liefert;
    ohne Hemmung ist es die Tagesfrist (`Bevollmaechtigte34.tagesfristEnde`, mit dem Neubeginn nach § 1 1. COVID-19-JuBG), mit der Lage `Notfristlage.ohneHemmung` immer. -/
theorem beantwortungsfristEnde_wie_notfrist (k : Fristkalender) (l : Notfristlage) (z : Tag) :
    Fristberechnung125.notfristEndeImVerfahren k .berufung l.art l.gegenVersaeumnisOderAnerkenntnisurteil z 28 = .am (beantwortungsfristEnde k l z) ∧
    beantwortungsfristEnde k .ohneHemmung z =
      Grundlagen.GerichtsfristFruehjahr2020.letzterTag (fun a => Bevollmaechtigte34.tagesfristEnde k a 28) z :=
  ⟨Fristberechnung125.notfristEndeTag_wie_im_verfahren k .berufung l z 28,
   Fristberechnung125.notfristEndeTag_ohne_hemmung k .berufung .ohneHemmung z 28 (by decide)⟩

theorem ruege_beispiele :
    nichtGehaltenZuRuegen false = .besteht ∧ nichtGehaltenZuRuegen true = .nichtGeregelt ∧
    ruegepflichtNachRechtsprechung .tatsachenfeststellung true = .besteht ∧
    ruegepflichtNachRechtsprechung .tatsachenfeststellung false = .ausgeschlossen ∧
    ruegepflichtNachRechtsprechung .verfahrensmangel true = .besteht ∧
    ruegepflichtNachRechtsprechung .verfahrensmangel false = .ausgeschlossen ∧
    ruegepflichtNachRechtsprechung .feststellungsmangel true = .ausgeschlossen ∧
    ruegepflichtNachRechtsprechung .rechtlicheBeurteilung true = .nichtGeregelt ∧
    rechtsmittelfunktionDerBeantwortung .tatsachenfeststellung .ja = .besteht ∧
    rechtsmittelfunktionDerBeantwortung .tatsachenfeststellung .nein = .nichtGeregelt ∧
    rechtsmittelfunktionDerBeantwortung .tatsachenfeststellung .offen = .offen ∧
    rechtsmittelfunktionDerBeantwortung .verfahrensmangel .ja = .besteht ∧
    rechtsmittelfunktionDerBeantwortung .verfahrensmangel .nein = .nichtGeregelt ∧
    rechtsmittelfunktionDerBeantwortung .verfahrensmangel .offen = .offen ∧
    rechtsmittelfunktionDerBeantwortung .feststellungsmangel .ja = .nichtGeregelt ∧
    rechtsmittelfunktionDerBeantwortung .rechtlicheBeurteilung .ja = .ausgeschlossen := by decide

/-- ‚Kann‘ und ‚wenn überhaupt‘ (RS0119592): Für Tatsachenfeststellung und Verfahrensmangel ergibt sich `besteht` nur aus der Eingabe, nicht aus dem Gegenstand allein; für die rechtliche Beurteilung gilt `ausgeschlossen` bei jeder Eingabe. Die Eingabe unterscheidet die Lesarten ‚wird zugebilligt‘ und ‚wird nicht zugebilligt‘. -/
theorem rechtsmittelfunktion_nur_moeglich (w : Wertung) :
    rechtsmittelfunktionDerBeantwortung .rechtlicheBeurteilung w = .ausgeschlossen ∧
    rechtsmittelfunktionDerBeantwortung .tatsachenfeststellung .nein ≠ rechtsmittelfunktionDerBeantwortung .tatsachenfeststellung .ja ∧
    rechtsmittelfunktionDerBeantwortung .verfahrensmangel .nein ≠ rechtsmittelfunktionDerBeantwortung .verfahrensmangel .ja := by
  refine ⟨rfl, ?_, ?_⟩ <;> decide

theorem vorbringen468_beispiele :
    neuesVorbringenDesBerufungsgegners true .ja = .besteht ∧ neuesVorbringenDesBerufungsgegners false .ja = .ausgeschlossen ∧
    neuesVorbringenDesBerufungsgegners true .nein = .nichtGeregelt ∧ neuesVorbringenDesBerufungsgegners false .nein = .nichtGeregelt ∧
    neuesVorbringenDesBerufungsgegners true .offen = .offen ∧ neuesVorbringenDesBerufungsgegners false .offen = .offen := by decide

theorem beantwortungserfordernisse_beispiele :
    beantwortungErfuellt true .ja = .besteht ∧ beantwortungErfuellt true .nein = .ausgeschlossen ∧
    beantwortungErfuellt true .offen = .offen ∧ beantwortungErfuellt false .ja = .ausgeschlossen ∧
    beantwortungErfuellt false .offen = .ausgeschlossen := by decide

theorem verstaendigung468_beispiele :
    verstaendigungDesBerufungswerbers true = .besteht ∧ verstaendigungDesBerufungswerbers false = .nichtGeregelt := by decide

/-- Vorlage: Die Frist für die Beantwortung endet am 28. 12. 2026; rechtzeitiges Einlangen löst die Vorlage aus, ebenso der fruchtlose Ablauf (`heute` nach dem Fristende, auch bei einer verspäteten Beantwortung); solange die Frist läuft und nichts eingelangt ist, ist nichts geregelt. -/
theorem vorlage468_beispiele :
    vorlagePflicht kalender2026 .ohneHemmung (tagNr 2026 11 27) (some (tagNr 2026 12 10)) (tagNr 2026 12 10) .keiner = .besteht ∧
    vorlagePflicht kalender2026 .ohneHemmung (tagNr 2026 11 27) (some (tagNr 2026 12 28)) (tagNr 2026 12 28) .keiner = .besteht ∧
    vorlagePflicht kalender2026 .ohneHemmung (tagNr 2026 11 27) none (tagNr 2026 12 28) .keiner = .nichtGeregelt ∧
    vorlagePflicht kalender2026 .ohneHemmung (tagNr 2026 11 27) none (tagNr 2026 12 29) .keiner = .besteht ∧
    vorlagePflicht kalender2026 .ohneHemmung (tagNr 2026 11 27) (some (tagNr 2026 12 29)) (tagNr 2026 12 29) .keiner = .besteht ∧
    vorlagePflicht kalender2026 .ohneHemmung (tagNr 2026 11 27) (some (tagNr 2026 12 29)) (tagNr 2026 12 28) .keiner = .nichtGeregelt := by decide

/-- Verfahrenshilfe (§ 468 Abs 3 mit § 464 Abs 3): Nach einem am 1. 12. gestellten und am 2. 12. abgewiesenen Antrag läuft die Frist bis 30. 12.; am 29. 12. ist die Vorlage nicht fällig (ohne Antrag am 29. 12. schon), am 31. 12. ja. Bei unentschiedenem Antrag ist die Vorlage nach dem unverschobenen Fristende (28. 12.) `offen`, vorher ‚nicht geregelt‘. -/
theorem vorlage_verfahrenshilfe :
    vorlagePflicht kalender2026 .ohneHemmung (tagNr 2026 11 27) none (tagNr 2026 12 29) .keiner = .besteht ∧
    vorlagePflicht kalender2026 .ohneHemmung (tagNr 2026 11 27) none (tagNr 2026 12 29) (.gestelltAbgewiesen (tagNr 2026 12 1) (tagNr 2026 12 2)) = .nichtGeregelt ∧
    vorlagePflicht kalender2026 .ohneHemmung (tagNr 2026 11 27) none (tagNr 2026 12 31) (.gestelltAbgewiesen (tagNr 2026 12 1) (tagNr 2026 12 2)) = .besteht ∧
    vorlagePflicht kalender2026 .ohneHemmung (tagNr 2026 11 27) none (tagNr 2026 12 29) (.gestelltUnentschieden (tagNr 2026 12 1)) = .offen ∧
    vorlagePflicht kalender2026 .ohneHemmung (tagNr 2026 11 27) none (tagNr 2026 12 28) (.gestelltUnentschieden (tagNr 2026 12 1)) = .nichtGeregelt ∧
    vorlagePflicht kalender2026 .ohneHemmung (tagNr 2026 11 27) (some (tagNr 2026 12 28)) (tagNr 2026 12 29) (.gestelltUnentschieden (tagNr 2026 12 1)) = .besteht ∧
    vorlagePflicht kalender2026 .ohneHemmung (tagNr 2026 11 27) (some (tagNr 2026 12 30)) (tagNr 2026 12 30) (.gestelltAbgewiesen (tagNr 2026 12 1) (tagNr 2026 12 2)) = .besteht := by decide

theorem vorbereitung468_beispiele :
    erledigungVorVorlage true false = .besteht ∧ erledigungVorVorlage false true = .besteht ∧ erledigungVorVorlage false false = .nichtGeregelt ∧
    verbesserungsversuchVorVorlage true = .besteht ∧ verbesserungsversuchVorVorlage false = .nichtGeregelt ∧
    vorlageOhneErledigungDesVerspaetungsantrags true true = .besteht ∧ vorlageOhneErledigungDesVerspaetungsantrags true false = .nichtGeregelt ∧
    vorlageOhneErledigungDesVerspaetungsantrags false true = .nichtGeregelt ∧
    parteiengehoerEntzogenDurchNichtvorlage true true = .besteht ∧ parteiengehoerEntzogenDurchNichtvorlage true false = .nichtGeregelt ∧
    parteiengehoerEntzogenDurchNichtvorlage false true = .nichtGeregelt := by decide

theorem abschriften_beispiele :
    aktenabschriftenVorzulegen true true = .besteht ∧ aktenabschriftenVorzulegen true false = .nichtGeregelt ∧
    aktenabschriftenVorzulegen false true = .nichtGeregelt := by decide

theorem selbststattgabe_beispiele :
    selbststattgabeBefugt true true = .besteht ∧ selbststattgabeBefugt true false = .nichtGeregelt ∧
    selbststattgabeBefugt false true = .nichtGeregelt ∧
    rechtsmittelGegenSelbststattgabe true = .ausgeschlossen ∧ rechtsmittelGegenSelbststattgabe false = .nichtGeregelt := by decide

/-- Der Wortlaut schließt jedes Rechtsmittel gegen die Selbststattgabe aus, auch gegen die Kostenentscheidung; nach dem Rechtssatz zweiter Instanz erfasst die Unanfechtbarkeit die Kostenentscheidung nicht. -/
theorem kostenentscheidung_wortlaut_und_rw :
    rechtsmittelGegenSelbststattgabe true = .ausgeschlossen ∧ rechtsmittelGegenSelbststattgabeNachRW true true = .nichtGeregelt ∧
    rechtsmittelGegenSelbststattgabeNachRW true false = .ausgeschlossen ∧ rechtsmittelGegenSelbststattgabeNachRW false false = .nichtGeregelt := by decide

theorem aktenpruefung_beispiele :
    aktenpruefungDurchVorsitzenden true = .besteht ∧ aktenpruefungDurchVorsitzenden false = .nichtGeregelt := by decide

theorem vorlage471_beispiele :
    vorlageAnBerufungssenat lageKeiner = .nichtGeregelt ∧
    vorlageAnBerufungssenat { lageKeiner with z1ZustaendigkeitFehlt := .ja } = .besteht ∧
    vorlageAnBerufungssenat { lageKeiner with z2UnzulaessigOderVerspaetet := .ja } = .besteht ∧
    vorlageAnBerufungssenat { lageKeiner with z3UrteilNichtAngegeben := .ja } = .besteht ∧
    vorlageAnBerufungssenat { lageKeiner with z3AntragFehlt := .ja } = .besteht ∧
    vorlageAnBerufungssenat { lageKeiner with z3GruendeFehlen := .ja } = .besteht ∧
    vorlageAnBerufungssenat { lageKeiner with z4VersaeumungBestritten := .ja } = .besteht ∧
    vorlageAnBerufungssenat { lageKeiner with z5NichtigkeitAngefochten := .ja } = .besteht ∧
    vorlageAnBerufungssenat { lageKeiner with z6EinredeausspruchAngefochten := .ja } = .besteht ∧
    vorlageAnBerufungssenat { lageKeiner with z7NichtigkeitVonAmtswegen := .ja } = .besteht ∧
    vorlageAnBerufungssenat { lageKeiner with z7NichtigkeitVonAmtswegen := .offen } = .offen ∧
    vorlageAnBerufungssenat { lageKeiner with z7NichtigkeitVonAmtswegen := .offen, z5NichtigkeitAngefochten := .ja } = .besteht := by decide

theorem vorlage471_monoton (l : Vorlagegruende471) : einerDerFaelleVorliegt l = .ja → vorlageAnBerufungssenat l = .besteht := by
  intro h
  simp [vorlageAnBerufungssenat, h, Ausgang.ausWertung]

theorem pruefungsreihenfolge_beispiele :
    pruefungDesMangels .ja .ja = .unzulaessig ∧ pruefungDesMangels .ja .nein = .unzulaessig ∧
    pruefungDesMangels .nein .ja = .verspaetet ∧ pruefungDesMangels .nein .nein = .keiner ∧
    pruefungDesMangels .nein .offen = .offen ∧ pruefungDesMangels .offen .ja = .offen ∧
    pruefungDesMangels .offen .nein = .offen := by decide

theorem z3468_beispiele :
    z3MangelVorhanden false .ja = .ja ∧ z3MangelVorhanden false .nein = .ja ∧
    z3MangelVorhanden true .ja = .nein ∧ z3MangelVorhanden true .nein = .ja ∧
    z3MangelVorhanden true .offen = .offen := by decide

/-- Z 4 nach Wortlaut und Rechtssatz: Bestreitet die Berufung die Versäumung nicht, aber die Säumnis beruht auf einem Verfahrensmangel, liefert der Wortlaut ‚nicht geregelt‘, der Rechtssatz `besteht`. -/
theorem z4_wortlaut_und_rechtssatz :
    z4NachWortlaut .nein = .nichtGeregelt ∧ z4NachRechtssatz .nein .ja = .besteht ∧
    z4NachWortlaut .ja = .besteht ∧ z4NachRechtssatz .ja .nein = .besteht ∧
    z4NachRechtssatz .nein .nein = .nichtGeregelt ∧ z4NachRechtssatz .nein .offen = .offen ∧
    rekursGegenVerwerfungNachZ4 true = .ausgeschlossen ∧ rekursGegenVerwerfungNachZ4 false = .nichtGeregelt ∧
    nurUnzulaessigeGruende .ja = .besteht ∧ nurUnzulaessigeGruende .nein = .nichtGeregelt ∧ nurUnzulaessigeGruende .offen = .offen := by decide

theorem unzulaessig472_beispiele :
    berufungUnzulaessig472 .nein .nein = .besteht ∧ berufungUnzulaessig472 .ja .ja = .besteht ∧
    berufungUnzulaessig472 .ja .nein = .nichtGeregelt ∧ berufungUnzulaessig472 .offen .nein = .offen ∧
    berufungUnzulaessig472 .offen .ja = .besteht ∧ berufungUnzulaessig472 .nein .offen = .besteht ∧
    streitgenosseBeschwert true = .nichtGeregelt ∧ streitgenosseBeschwert false = .ausgeschlossen ∧
    nebenintervenientenRechtsmittelZurueckzuweisen true true = .besteht ∧ nebenintervenientenRechtsmittelZurueckzuweisen true false = .nichtGeregelt ∧
    nebenintervenientenRechtsmittelZurueckzuweisen false true = .nichtGeregelt ∧
    nichtigkeitBeiSachentscheidung true true = .besteht ∧ nichtigkeitBeiSachentscheidung true false = .nichtGeregelt ∧
    nichtigkeitBeiSachentscheidung false true = .nichtGeregelt := by decide

theorem verzicht468_beispiele :
    verzichtLiegtVor true .ja false = .ja ∧ verzichtLiegtVor false .ja false = .nein ∧ verzichtLiegtVor true .nein false = .nein ∧
    verzichtLiegtVor true .offen false = .offen ∧
    verzichtTrotzWillensmangel true = .besteht ∧ verzichtTrotzWillensmangel false = .nichtGeregelt ∧
    annahmeKeineBedingungDesVerzichts .ja true true = .besteht ∧ annahmeKeineBedingungDesVerzichts .ja true false = .besteht ∧
    annahmeKeineBedingungDesVerzichts .ja false true = .nichtGeregelt ∧
    annahmeKeineBedingungDesVerzichts .nein true false = .nichtGeregelt ∧ annahmeKeineBedingungDesVerzichts .nein true true = .nichtGeregelt ∧
    annahmeKeineBedingungDesVerzichts .offen true false = .offen := by decide

/-- Die Zahlung der Prozesskosten ist für die Frage, ob ein Verzicht vorliegt, ohne Bedeutung (OGH RS0037317). -/
theorem kostenzahlung_unerheblich (a : Bool) (w : Wertung) : verzichtLiegtVor a w true = verzichtLiegtVor a w false := rfl

/-- Ob der Gegner den Verzicht angenommen hat, ist für die Wirksamkeit ohne Bedeutung (§ 472 Abs 2). -/
theorem annahme_unerheblich (w : Wertung) (b : Bool) : annahmeKeineBedingungDesVerzichts w b true = annahmeKeineBedingungDesVerzichts w b false := rfl

theorem streitgenosse_beispiele :
    streitgenosseBeschwert true = .nichtGeregelt ∧ streitgenosseBeschwert false = .ausgeschlossen := by decide

/-- ‚Nur durch die Entscheidung gegenüber seinem Gegner‘ (RS0125569) ist eine notwendige Bedingung: Aus ihr allein folgt nie `besteht`, ohne sie ist die Beschwer ausgeschlossen. -/
theorem streitgenosse_notwendige_bedingung (b : Bool) :
    streitgenosseBeschwert b ≠ .besteht ∧ (streitgenosseBeschwert b = .ausgeschlossen ↔ b = false) := by
  cases b <;> simp [streitgenosseBeschwert]

theorem senat468_beispiele :
    senatEntscheidetOhneVerhandlung .besteht false = .besteht ∧ senatEntscheidetOhneVerhandlung .offen false = .offen ∧
    senatEntscheidetOhneVerhandlung .nichtGeregelt false = .nichtGeregelt ∧ senatEntscheidetOhneVerhandlung .ausgeschlossen false = .nichtGeregelt := by decide

/-- Der Antrag auf Anberaumung einer Berufungsverhandlung ändert bei einem Fall des § 471 nichts (OGH RS0041891). -/
theorem antrag_aendert_nichts (v : Ausgang) : senatEntscheidetOhneVerhandlung v true = senatEntscheidetOhneVerhandlung v false := rfl

theorem erhebungen468_beispiele :
    erhebungenAnzuordnen .ja = .besteht ∧ erhebungenAnzuordnen .nein = .nichtGeregelt ∧ erhebungenAnzuordnen .offen = .offen ∧
    stellungnahmeZuErhebungen true false = .besteht ∧ stellungnahmeZuErhebungen true true = .nichtGeregelt ∧
    stellungnahmeZuErhebungen false false = .nichtGeregelt ∧
    umwuerdigungDurchErhebungen true = .ausgeschlossen ∧ umwuerdigungDurchErhebungen false = .nichtGeregelt ∧
    zurueckverweisungZurNichtigkeitspruefung true = .ausgeschlossen ∧ zurueckverweisungZurNichtigkeitspruefung false = .nichtGeregelt := by decide

end AustrianLawLean.ZPO.Berufungsbeantwortung468
