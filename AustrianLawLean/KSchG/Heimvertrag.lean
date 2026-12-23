import AustrianLawLean.KSchG.Geltungsbereich
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Heimvertrag (§§ 27b bis 27i KSchG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026 (keine künftige Fassung kundgemacht, geprüft mit
`--datum 2028-06-01`), CC BY 4.0. KSchG § 27b (`NOR40050342`), § 27d (`NOR40204975`), § 27e
(`NOR40050345`), § 27f (`NOR40050346`), § 27g (`NOR40050347`), § 27h (`NOR40050348`), § 27i
(`NOR40050349`).

Zitate:
* **§ 27b Abs 1 KSchG:** „Die §§ 27b bis 27i regeln bestimmte Aspekte zivilrechtlicher Verträge
  zwischen den Trägern und den Bewohnern von Altenheimen, Pflegeheimen und anderen Einrichtungen, in
  denen wenigstens drei Menschen aufgenommen werden können. Sie gelten für Verträge über die dauernde
  oder auch nur vorübergehende Unterkunft, Betreuung und Pflege in solchen Einrichtungen
  (Heimverträge). Auf Verträge über die Übernahme der Pflege und Erziehung von Minderjährigen in Heimen
  oder anderen Einrichtungen sowie auf Verträge über die Aufnahme, Pflege und Betreuung von
  Pfleglingen in Krankenanstalten und stationären Einrichtungen für medizinische
  Rehabilitationsmaßnahmen sind diese Bestimmungen nicht anzuwenden.“
* **§ 27d Abs 1 KSchG:** „Der Heimvertrag hat zumindest Angaben zu enthalten über 1. den Namen (die
  Firma) und die Anschrift der Vertragsteile; 2. die Dauer des Vertragsverhältnisses; 3. die
  Räumlichkeiten (Wohnräume, in denen der Bewohner untergebracht wird, sowie Gemeinschaftsräume und
  -einrichtungen), deren Ausstattung, die Wäscheversorgung und die Reinigung der Wohnräume; 4. die
  allgemeine Verpflegung der Heimbewohner; 5. die Leistungen im Rahmen der Grundbetreuung, wie etwa die
  Pflege bei kurzen Erkrankungen, die Einrichtung eines Bereitschaftsdienstes und die Unterstützung des
  Bewohners in persönlichen Angelegenheiten; 6. die Fälligkeit und die Höhe des Entgelts, eine
  Aufschlüsselung des Entgelts jeweils für Unterkunft, Verpflegung, Grundbetreuung, besondere
  Pflegeleistungen und zusätzliche Leistungen sowie die vom Träger der Sozial- oder Behindertenhilfe
  gedeckten Leistungen und 7. die Vorgangsweise des Heimträgers bei Beendigung des
  Vertragsverhältnisses.“
* **§ 27d Abs 2 KSchG** (Einleitung und Schluss): „Sofern und soweit der Heimträger solche Leistungen
  erbringt, vermittelt oder verlangt, hat der Heimvertrag zudem Angaben zu enthalten über […] Wenn und
  soweit der Heimträger solche Leistungen nicht erbringt, vermittelt oder verlangt, hat er darauf im
  Heimvertrag hinzuweisen.“ (Z 1 bis 6: besondere Verpflegungsleistungen, besondere Pflegeleistungen,
  medizinische und therapeutische Leistungen, Dienstleistungen Dritter, soziale und kulturelle
  Betreuung, Kaution.)
* **§ 27d Abs 3 KSchG** (Einleitung): „Der Heimvertrag hat ferner insbesondere Feststellungen
  hinsichtlich folgender Persönlichkeitsrechte des Heimbewohners zu enthalten:“ (Z 1 bis 7).
* **§ 27d Abs 4 und 5 KSchG:** „Die einzelnen Inhalte des Vertrags sind einfach und verständlich, aber
  doch umfassend und genau zu umschreiben.“ „Der Heimvertrag ist bis zur Aufnahme des Heimbewohners, bei
  auf unbestimmte Zeit laufenden Vertragsverhältnissen aber spätestens innerhalb von drei Monaten ab der
  Aufnahme, schriftlich zu errichten. Der Heimträger hat dem Heimbewohner, dessen Vertreter und der
  Vertrauensperson (§ 27e Abs. 1) eine Abschrift der Vertragsurkunde auszufolgen. Auf den Mangel der
  Form kann sich nur der Heimbewohner berufen.“
* **§ 27d Abs 6 KSchG:** „Ein Erwachsenenvertreter bedarf für den Abschluss eines Heimvertrags nicht
  der gerichtlichen Genehmigung, wenn der Heimvertrag die inhaltlichen und formellen Voraussetzungen
  der Abs. 1 bis 5 erfüllt und das Entgelt in den Einkommens- und Vermögensverhältnissen der
  vertretenen Person Deckung findet oder durch die Sozialhilfe getragen wird.“
* **§ 27e Abs 2 KSchG:** „Wenn ein Heimbewohner seine Pflichten aus dem Vertrag gröblich verletzt oder
  den Betrieb des Heimes schwerwiegend gestört hat, hat ihn der Träger zu ermahnen und auf die
  möglichen Folgen der Fortsetzung seines Verhaltens hinzuweisen. Der Vertreter des Heimbewohners und
  dessen Vertrauensperson sind zu diesem Termin unter Bekanntgabe des Grundes mit eingeschriebenem
  Brief zu laden. Der Träger hat dem Heimbewohner, dessen Vertreter und der Vertrauensperson
  unverzüglich eine Abschrift dieser Ermahnung auszufolgen oder mit eingeschriebenem Brief zu
  übersenden.“
* **§ 27f KSchG:** „Bei Mängeln der Leistungen des Heimträgers mindert sich das Entgelt entsprechend
  der Dauer und Schwere des Mangels. Gleiches gilt für Leistungen, die sich der Heimträger während
  einer Abwesenheit des Heimbewohners von mehr als drei Tagen erspart.“
* **§ 27g Abs 1 KSchG:** „Sofern der Heimträger vom Heimbewohner eine Kaution verlangt, darf deren
  Höhe das Entgelt für einen Monat, bei einem Heimbewohner, bei dem das Entgelt ganz oder teilweise vom
  Träger der Sozialhilfe geleistet wird, aber den Betrag von 300 Euro nicht übersteigen.“
* **§ 27h KSchG:** „Der Heimbewohner kann das Vertragsverhältnis – vorbehaltlich der sofortigen
  Kündigung aus einem wichtigen Grund – jederzeit unter Einhaltung einer einmonatigen Kündigungsfrist
  zum jeweiligen Monatsende kündigen.“ (Abs 1 Satz 1) „Der Heimvertrag wird durch den Tod des
  Heimbewohners aufgehoben. Der Heimträger hat dem Rechtsnachfolger des Heimbewohners ein bereits im
  Voraus gezahltes Entgelt anteilig zu erstatten.“ (Abs 2)
* **§ 27i Abs 1 KSchG:** „Der Heimträger kann das Vertragsverhältnis nur aus wichtigen Gründen
  schriftlich unter Angabe der Gründe und unter Einhaltung einer einmonatigen Kündigungsfrist, im Fall
  der Z 1 aber einer Frist von drei Monaten, zum jeweiligen Monatsende kündigen. Ein wichtiger Grund
  liegt insbesondere vor, wenn 1. der Betrieb des Heimes eingestellt oder wesentlich eingeschränkt
  wird; 2. der Gesundheitszustand des Heimbewohners sich so verändert hat, dass die sachgerechte und
  medizinisch gebotene Betreuung und Pflege im Heim nicht mehr durchgeführt werden können; 3. der
  Heimbewohner den Heimbetrieb trotz einer Ermahnung des Trägers (§ 27e Abs. 2) und trotz der von
  diesem dagegen ergriffenen zumutbaren Maßnahmen zur Abhilfe fortgesetzt derart schwer stört, dass
  dem Träger oder den anderen Bewohnern sein weiterer Aufenthalt im Heim nicht mehr zugemutet werden
  kann, oder 4. der Heimbewohner trotz einer nach Eintritt der Fälligkeit erfolgten Ermahnung (§ 27e
  Abs. 2) mit der Zahlung des Entgelts mindestens zwei Monate in Verzug ist.“
* **§ 27i Abs 2 Satz 2 KSchG:** „Eine auf Abs. 1 Z 4 gestützte Kündigung ist unwirksam, wenn der
  Rückstand binnen 14 Tagen nach Rechtskraft dieses Beschlusses entrichtet wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KSchG §27i"` und `"KSchG §27f"`, Gericht `Justiz`.
* **RS0130860** (OGH 7 Ob 102/16z, ECLI:AT:OGH0002:2016:RS0130860): »§ 27i Abs 1 KSchG zählt die
  praktisch bedeutsamen Kündigungsgründe demonstrativ auf. Das Gericht hat zu werten, ob den gesetzlich
  nicht geregelten Fällen dieselbe Bedeutung zukommt wie den gesetzlich geregelten
  Kündigungstatbeständen.« Im Modell: `Grund.sonstiger` mit dem Parameter `gleichwertig`.
* **RS0130861** (ECLI:AT:OGH0002:2016:RS0130861): Der Grad der Zumutbarkeit ist bei der Kündigung nach
  § 27i Abs 1 Z 3 KSchG stark angehoben (Normzweck: auch dementen, depressiven, verwirrten oder an
  starken Schmerzen leidenden Bewohnern den Platz zu erhalten). Im Modell: `unzumutbar` ist Parameter (seit AP 209c eine
  `Grundlagen.Wertung.Wertung` mit Voreinstellung `offen`).
* **OGH 6. 7. 2016, 7 Ob 102/16z, Punkt C.II.6 und 7.3** (ECLI:AT:OGH0002:2019:E115339, so im RIS; Sicherungsverfahren, der
  Fall betraf die Störung durch eine Angehörige, Punkt C.II.6 ist ein Obersatz, Punkt 7.3 wendet ihn unter der Voraussetzung an, dass man die Störung durch die Angehörige
  einem Grund der Z 3 gleichhält). Der OGH übernimmt die Erläuterungen
  (ErläutRV 202 BlgNR 22. GP 12): »Zum zweiten setzt die wirksame Kündigung voraus, dass der Träger alle ihm zumutbaren Maßnahmen gegen die Störung des Heimbetriebs durch den betreffenden Bewohner ergriffen hat.« »Zum vierten wird sich der Träger auf diesen Kündigungsgrund nicht berufen können, wenn er sich vertraglich zu besonderen Pflegeleistungen dem betreffenden Bewohner gegenüber verpflichtet hat«.
  In Punkt 7.3 zählt er bei Störung durch die Sachwalterin auch die Einbeziehung des Sachwalterschaftsgerichts zu den
  zumutbaren Maßnahmen. Im Modell: `alleZumutbarenErgriffen`, `ohnePflegezusage`. Abgefragt am 23. 12. 2026: Norm
  `KSchG §27i` (Justiz) ergibt weiterhin nur die vier hier genannten Rechtssätze, keiner zur Abhilfe.
* **OGH 24. 2. 2010, 3 Ob 268/09x** (ECLI:AT:OGH0002:2010:0030OB00268.09X.0224.000, Verbandsverfahren zu einer Kündigungsklausel; gefunden
  mit der Suche in den Entscheidungstexten, `--entscheidungstexte`): »Der Heimträger ist daher verpflichtet, alle zumutbaren Maßnahmen gegen die Störung zu ergreifen, dazu gehört allenfalls auch das Bemühen um eine (psychotherapeutische oder psychologische) Behandlung oder die Durchführung medizinischer Maßnahmen.«
  Weil die Klausel diese Verpflichtungen nicht nannte, war sie unzulässig; der Satz trägt dort also die Entscheidung. Im Modell: `alleZumutbarenErgriffen`.
* **RS0124627, RS0124628** (OGH 8 Ob 119/08w; 7 Ob 91/09x, ECLI:AT:OGH0002:2009:RS0124627,
  ECLI:AT:OGH0002:2009:RS0124628): Beide Rechtssätze betreffen je eine bestimmte AGB-Klausel: »Der
  Heimträger ist weiters berechtigt, den Vertrag bei besonders schwerwiegenden Verstößen des
  Heimbewohners mit sofortiger Wirkung vorzeitig aufzulösen.« mit dem Zusatz „insbesondere“ bei
  unmittelbar drohender Gefahr (RS0124628) beziehungsweise bei einer mit mehr als einjähriger Freiheitsstrafe
  bedrohten Tat (RS0124627); die Klausel ist unzulässig. Dass jede Klausel mit sofortiger Auflösung
  unzulässig wäre, steht nicht im Wortlaut (Analogie). Im Modell: Die Kündigung ohne Gründe aus
  § 27i Abs 1 ist `keinWichtigerGrund`; die Klauselkontrolle selbst ist nicht modelliert.
* **RS0124338** (ECLI:AT:OGH0002:2008:RS0124338): Die bei Abwesenheit jedenfalls eintretende, wenn auch noch
  so geringe konkrete Ersparnis muss nach § 27f zweiter Satz KSchG zumindest als Pauschale
  gutgeschrieben werden; der Umfang ist eine Einzelfrage. **RS0121719**
  (ECLI:AT:OGH0002:2007:RS0121719): Die Minderung darf schon im Heimvertrag mit pauschalen, den
  Durchschnittsverhältnissen angemessenen Tagessätzen festgelegt werden. Im Modell: Die Ersparnis je
  Tag ist Parameter.
* **OGH 3 Ob 180/08d** (Entscheidungstext zu RS0124338, 19. November 2008; kein Rechtssatz): Das Gericht bezeichnet die Bestimmung des § 27f zweiter Satz KSchG als „einigermaßen unklar“ und lässt in einem Nebensatz offen, (`ECLI:AT:OGH0002:2008:0030OB00180.08D.1119.000`) »auch wenn es zuträfe, dass für die ersten drei Tage der jeweiligen
  Abwesenheit die Klausel den Bewohner besser stellte als § 27f KSchG«. Das spricht dafür, dass die
  ersten drei Tage nach § 27f nicht gemindert würden (Lesart B unten), entscheidet es aber nicht.
  **Issue #46, teilweise (Entscheidungstext JJT_20081119_OGH0002_0030OB00180_08D0000_000 am RIS gelesen, Stand
  9. 12. 2026):** Die Streitfrage steht im Sachverhaltsteil als **Parteivorbringen**, nicht als Wertung des Gerichts. Der Verband (klagende Partei) trug zur Abwesenheitsklausel vor: »Darüber hinaus umfasse die Entgeltminderung bei einer mehr als dreitägigen Abwesenheit den gesamten Zeitraum der Abwesenheit und sei nicht erst, wie in der angefochtenen Klausel vereinbart, ab dem zweiten Tag zu gewähren.« (Lesart A). Die beklagte Heimträgerin trug vor: »Nach der vertraglichen Bestimmung erhalte der Heimbewohner bereits ab dem ersten Tag der Abwesenheit die ersparten Kosten gutgeschrieben, während dies nach dem Gesetz erst bei mehr als dreitägiger Abwesenheit der Fall sei.« (näher an Lesart B). Die Klausel im Vertrag (Klagebegehren Punkt 3) lautete: »Für die Dauer von Abwesenheiten vermindern sich ab jedem vollen Tag der Abwesenheit die [...] Heimentgelte um den [...] Betrag (Lebensmitteleinsatz je Tag für eine Vollverpflegung). Die Höhe dieses Betrags zum Zeitpunkt des Heimeintritts: 3,04 Euro.« Sie unterscheidet nicht nach der Dauer der Abwesenheit. Das Erstgericht hatte sie nur in einer umformulierten Fassung (»bei einer Abwesenheit von mehr als drei Tagen ab jedem weiteren vollen Tag«) untersagt; der OGH lehnte diese Umformulierung ab (»bei der nicht nach der Dauer der Abwesenheit differenzierenden Klausel«) und untersagte die Klausel wegen zu geringer Ersparnis (nur Verpflegung berücksichtigt), ohne den Beginn der Minderung zu entscheiden: »auch wenn es zuträfe, dass für die ersten drei Tage der jeweiligen Abwesenheit die Klausel den Bewohner
  besser stellte als § 27f KSchG«. Parteivorbringen bindet nicht; die Frage bleibt offen. Die weiteren
  Entscheidungstexte zu § 27f Satz 2 sind für den Beginn ohne Aussage: 1 Ob 230/06i (JJT_20070123_OGH0002_0010OB00230_06I0000_000, Klausel »von mehr als einem Tag«, nur Pauschalierung und Höhe), 3 Ob 268/09x (JJT_20100224_OGH0002_0030OB00268_09X0000_000,
  Energieersparnis bei Einzelzimmern), 1 Ob 102/10x (JJT_20100706_OGH0002_0010OB00102_10X0000_000, Entgelt nach Tod; nennt „mehr als drei Tagen“
  nur im Wortlaut). Abgefragt (Stand 9. 12. 2026): OGD-Volltextsuche Justiz mit ‚27f KSchG‘, ‚Heimbewohner Abwesenheit‘,
  ‚Heimvertrag Abwesenheit Tage‘, ‚Heimträger erspart Abwesenheit‘; Treffer nur diese vier Entscheidungen
  (RS0121719, RS0124338 und der Rechtssatz zu 3 Ob 268/09x).
* **§ 27g Abs 1 KSchG** (Stand 15. 12. 2026): `ris.py judikatur "KSchG §27g"` Justiz: 0 Treffer; Volltextsuche „Heimvertrag Kaution“: nur allgemeine Rechtssätze zur Klauselkontrolle (§ 879 Abs 3 ABGB, § 6 KSchG), keiner zur Höhe der Kaution. Die Fassung ist seit dem Inkrafttreten (`--datum 2004-07-01`) unverändert. Materialien zur Höhe (Lesart bei Sozialhilfe, Befund 15 von Offenes Recht): ErläutRV 202 BlgNR XXII. GP, zu § 27g: »Die Höhe der Kaution soll jedoch im Interesse der Heimbewohner beschränkt werden, sie darf den Betrag von 400 Euro nicht übersteigen.«; Justizausschussbericht 377 BlgNR XXII. GP (`https://www.parlament.gv.at/dokument/XXII/I/377/fname_014419.pdf`), zu Z 3: »Bei solchen Bewohnern soll die Obergrenze mit dem Betrag von 300 Euro limitiert werden.« (volle Stelle bei den Befunden).
* **ErläutRV 202 BlgNR XXII. GP** (Heimvertragsgesetz, `https://www.parlament.gv.at/dokument/XXII/I/202/fname_007567.pdf`,
  zu § 27f KSchG, Nr 2): „Zur Preisminderung soll es nach dem zweiten Satz des § 27f KSchG auch dann kommen,
  wenn der Heimbewohner länger als drei Tage abwesend ist. […] Die Entgeltminderung wird in einem solchen Fall
  dem entsprechen, was sich der Heimträger durch die Abwesenheit des Bewohners erspart.“ Die Erläuterungen sagen
  nicht ausdrücklich, ob die ersten drei Tage mitzählen; „durch die Abwesenheit“ lässt sich als gesamte
  Abwesenheit lesen (Lesart A), das ist aber eine Deutung, kein Wortlaut.

## Befunde

* **Zwei Lesarten der Abwesenheit (`abwesenheitsMinderung`, `abwesenheitsMinderungAbVierterTag`,
  `lesarten_unterschied`):** § 27f Satz 2 spricht von Leistungen, die sich der Heimträger „während
  einer Abwesenheit des Heimbewohners von mehr als drei Tagen“ erspart. **Lesart A**
  (`abwesenheitsMinderung`, `sprung_bei_vier_tagen`): Dauert die Abwesenheit mehr als drei Tage, mindert
  sich das Entgelt um die Ersparnis für die ganze Abwesenheit; bei drei Tagen nichts, bei vier Tagen die
  Ersparnis aller vier Tage (Sprung). **Lesart B** (`abwesenheitsMinderungAbVierterTag`): Es werden nur die
  Tage ab dem vierten gemindert. A liegt immer um genau drei Tagesersparnisse über B
  (`lesarten_unterschied`). RS0124338 und RS0121719 entscheiden das nicht; der Entscheidungstext
  3 Ob 180/08d (siehe Rechtsprechung) deutet in einem hypothetischen Nebensatz eher auf B hin, die
  Erläuterungen zur Regierungsvorlage (siehe Rechtsprechung) lassen sich eher als A lesen. Das Modell bleibt bei A als Voreinstellung
  und führt B daneben; offen (Issue).
* **Zahlungsverzug allein genügt nicht (`z4_braucht_ermahnung_und_zwei_monate`):** Eine Kündigung nach
  § 27i Abs 1 Z 4 ist im Modell nur zulässig mit ordnungsgemäßer Ermahnung nach § 27e Abs 2 und
  mindestens zwei Monaten Rückstand; mit nur einem Monat Verzug gibt es keinen wichtigen Grund
  (`kuendigung_alle_ausgaenge`).
* **Drei Monate nur bei Betriebseinstellung (`frist_drei_monate_nur_z1`):** Nur bei Einstellung oder
  wesentlicher Einschränkung des Betriebes kündigt der Träger mit drei Monaten, sonst mit einem Monat;
  im Modell endet das Vertragsverhältnis zum Monatsende `Kündigungsmonat + Frist`
  (`ende_mindestens_einen_monat_spaeter`).
* **Der Formmangel gehört nur dem Bewohner (`formmangel_nur_bewohner`):** Auf den Mangel der
  Schriftform kann sich nur der Heimbewohner berufen (§ 27d Abs 5 Satz 3).
* **Der Erwachsenenvertreter braucht oft keine Genehmigung (`genehmigung_entfaellt_nur_bei_gedecktem_entgelt`):**
  Nur wenn der Heimvertrag vollständig und schriftlich ist und das Entgelt gedeckt oder von der
  Sozialhilfe getragen wird, entfällt die gerichtliche Genehmigung nach § 27d Abs 6; sonst bleibt es bei
  den allgemeinen Regeln (`richtetSichNachAllgemeinenRegeln`, nicht „genehmigungspflichtig“).
* **Die Kaution bei Sozialhilfe hat eine Obergrenze (`kaution_sozialhilfe_nie_hoeher`):** 300 Euro; bei Entgelten ab 300 Euro
  ist die Sozialhilfegrenze nie höher als die allgemeine Grenze. **Zwei Lesarten (Befund 15 von Offenes Recht, im Wortlaut
  offen):** § 27g Abs 1 Satz 1 sagt, die Kaution dürfe „das Entgelt für einen Monat, bei einem Heimbewohner, bei dem das Entgelt
  ganz oder teilweise vom Träger der Sozialhilfe geleistet wird, aber den Betrag von 300 Euro nicht übersteigen“. **Lesart A**
  (`monatsentgeltUndGrenze`): Das Monatsentgelt bleibt Obergrenze, bei Sozialhilfe gilt zusätzlich höchstens 300 Euro (das
  Kleinere von beiden). **Lesart B** (`nurGrenze`): Bei Sozialhilfe gilt allein 300 Euro. Sie unterscheiden sich genau dann, wenn
  Sozialhilfe geleistet wird und das Monatsentgelt unter 300 Euro liegt (`lesarten_kaution_weichen_ab_gdw`): bei 200 Euro
  Entgelt wären 250 Euro Kaution nach B zulässig, nach A nicht (`lesarten_kaution_beispiel`). **Belege:** Eine Entscheidung gibt es nicht (RIS
  Justiz, „KSchG §27g“: 0 Treffer; VwGH und VfGH nicht abgefragt). Die Materialien stützen B etwas besser, entscheiden aber den Fall nicht: Die Regierungsvorlage
  (ErläutRV 202 BlgNR XXII. GP) wollte eine einheitliche Grenze (»darf den Betrag von 400 Euro nicht übersteigen«); der
  Justizausschussbericht (AB 377 BlgNR XXII. GP, zu Z 3, § 27g Abs 1 KSchG) ersetzt sie für Selbstzahler durch »den Betrag […], den die
  Parteien als monatliches Entgelt vereinbart haben«, und sagt zu Sozialhilfeempfängern: »Bei solchen Bewohnern soll die Obergrenze
  mit dem Betrag von 300 Euro limitiert werden. Das entspricht etwa den derzeit in Salzburg vom Sozialhilfeträger geleisteten
  Kautionen.« Das nennt 300 Euro als die Obergrenze (Lesart B), äußert sich aber nicht zum Entgelt unter 300 Euro. Das Modell
  rechnet mit B als Voreinstellung (`kautionHoechst`, `kautionHoechst_ist_nurGrenze`); die Gegenlesart ist `kautionHoechstL`
  und kein Befund über das Gesetz.

**Annahmen:** (1) Zeitpunkte sind Monats- bzw. Tagesnummern; die Fristberechnung nach Monatsenden ist
vereinfacht (`ende = Kündigungsmonat + Frist`). (2) Heimträger und Bewohner werden mit
`Geltungsbereich.Partei` beschrieben; ob ein Heimträger Unternehmer ist, entscheidet der Aufrufer.

* **Die Zumutbarkeit ist eine Wertung, `offen` ist nicht „nein“ (AP 209c, `grundLiegtVorW`, `pruefeKuendigung_entschieden`,
  `pruefeKuendigung_monoton_exakt`):** Ob dem Träger oder den anderen Bewohnern der weitere Aufenthalt nicht mehr zugemutet
  werden kann (§ 27i Abs 1 Z 3), war ein `Bool := false`; ohne Angabe lieferte die Prüfung still „kein wichtiger Grund“. Jetzt ist
  `unzumutbar` eine `Wertung` (Voreinstellung `offen`), und `grundLiegtVorW` verknüpft sie nach Kleene mit den Tatsachen
  (ordnungsgemäße Ermahnung): Fehlt eine Voraussetzung, steht „kein Grund“ auch bei offener Zumutbarkeit fest
  (`keinWichtigerGrund`, feststehend schlägt offen); sind die übrigen Voraussetzungen erfüllt und die Zumutbarkeit offen, ist der
  Ausgang der eigene `Ergebnis.wichtigerGrundOffen` (weder zulässig noch unzulässig, kein Ende berechnet). Monotonie und
  Exaktheit sind in der Sprache von `Grundlagen.WertungSchnittstelle` bewiesen.
* **Auch die Gleichwertigkeit ist eine Wertung (AP 209c Gruppe 7, Issue #804, `gleichwertig`, `grundLiegtVorW_exakt`):** Ob ein
  gesetzlich nicht geregelter Grund dieselbe Bedeutung hat wie die geregelten (§ 27i Abs 1 letzter Satz, RS0130860: „Das Gericht hat
  zu werten“), war ein `Bool := false`; ohne Angabe lieferte die Prüfung still „kein wichtiger Grund“. Jetzt ist `gleichwertig` eine
  `Wertung` (Voreinstellung `offen`): bei einem sonstigen Grund ist der Ausgang `Ergebnis.wichtigerGrundOffen`, bis das Gericht
  gewertet hat.
* **Die Abhilfe: alle zumutbaren Maßnahmen (Issue #873, `alleZumutbarenErgriffen`,
  `ohneMassnahmeGenuegt`, `unterlassene_massnahme_kein_grund`):** Der Wortlaut nennt die
  „ergriffenen zumutbaren Maßnahmen zur Abhilfe“. Die ErläutRV 202 BlgNR XXII. GP, zu § 27i, verlangen, ‚dass der Träger
  alle ihm zumutbaren Maßnahmen gegen die Störung des Heimbetriebs durch den betreffenden Bewohner ergriffen hat‘
  (`https://www.parlament.gv.at/dokument/XXII/I/202/fname_007567.pdf`). Der Justizausschuss (AB 377 BlgNR XXII. GP,
  Feststellung, dort mit ‚§ 27i Abs. 2 Z 3‘ bezeichnet, dem Inhalt nach Abs 1 Z 3) hält fest, der Träger habe ‚im
  Allgemeinen auch für eine entsprechende medizinische, psychotherapeutische oder psychologische Behandlung‘ des Bewohners
  zu sorgen (`https://www.parlament.gv.at/dokument/XXII/I/377/fname_014419.pdf`; beide Fundstellen abgerufen am 23. 12. 2026).
  Der OGH verlangt dasselbe (3 Ob 268/09x, tragend bei der Prüfung einer Klausel; 7 Ob 102/16z mit dem Satz der Erläuterungen; siehe Rechtsprechung).
  Das Modell führt deshalb die Wertung `alleZumutbarenErgriffen`: Ist eine zumutbare Maßnahme unterblieben, liegt der Grund
  nicht vor, auch wenn andere ergriffen wurden. Ob die Behandlung im Einzelfall zumutbar war, entscheidet der Aufrufer
  (‚im Allgemeinen‘ ist keine ausnahmslose Regel).
* **Keine zumutbare Maßnahme vorhanden (`ohneMassnahmeGenuegt`):** War keine Maßnahme zumutbar und wurde deshalb keine ergriffen, folgt aus ‚alle zumutbaren‘ (Materialien, OGH) als
  eigener Schluss, dass nichts fehlt; den Fall behandeln sie nicht, der Wortlaut spricht dagegen von ‚ergriffenen‘ Maßnahmen.
  Eine Entscheidung dazu fand sich nicht; die Lesart ist eine Eingabe mit Voreinstellung `offen`.
* **Zusage besonderer Pflegeleistungen (`ohnePflegezusage`):** Nach denselben Erläuterungen und 7 Ob 102/16z wird sich der Träger auf diesen
  Grund nicht berufen können, ‚wenn er sich vertraglich zu besonderen Pflegeleistungen dem betreffenden Bewohner gegenüber
  verpflichtet hat‘. Der Wortlaut sagt das nicht. Ob eine Zusage eine solche Verpflichtung zu besonderen Pflegeleistungen ist, ist eine Wertung.
  Wie weit die Ausnahme reicht, sagen die Erläuterungen zu § 27i nicht. Zu § 27d Abs 2 Z 2 verwenden sie ‚besondere
  Pflegeleistungen‘ für das, was im Heimvertrag für längere Pflegebedürftigkeit zu vereinbaren ist; ob schon jede solche
  Vereinbarung die Berufung ausschließt, bleibt dem Aufrufer überlassen (Voreinstellung `offen`).
* **Änderung gegenüber der früheren Fassung des Modells:** Das Feld `abhilfeZumutbar` (die ergriffenen Maßnahmen waren
  zumutbar) ist entfallen. Mit ihm konnte eine unterlassene zumutbare Maßnahme nicht ausgedrückt werden: Eine ergriffene,
  als zumutbar gewertete Maßnahme genügte. Bei einer Störung mit ordnungsgemäßer Ermahnung und ohne Angaben zu den Wertungen ist der Ausgang nun offen, auch wenn keine
  Maßnahme ergriffen wurde (früher „kein wichtiger Grund“). Die Zumutbarkeit der Fortsetzung bleibt die eigene Wertung `unzumutbar`;
  `grundLiegtVorW` verknüpft alle nach Kleene, jede genau einmal.

## Spannungen

### Alle zumutbaren Maßnahmen und keine Verpflichtung zu besonderer Pflege: der OGH verlangt mehr, als der Wortlaut sagt
**Art:** Ergänzung

**Wortlaut:** § 27i Abs 1 Z 3 KSchG: „trotz der von diesem dagegen ergriffenen zumutbaren Maßnahmen zur Abhilfe“ (NOR40050349)

**Rechtsprechung:** OGH 7 Ob 102/16z, 6. 7. 2016, Punkt C.II.6: »Zum zweiten setzt die wirksame Kündigung voraus, dass der Träger alle ihm zumutbaren Maßnahmen gegen die Störung des Heimbetriebs durch den betreffenden Bewohner ergriffen hat.«
»Zum vierten wird sich der Träger auf diesen Kündigungsgrund nicht berufen können, wenn er sich vertraglich zu besonderen Pflegeleistungen dem betreffenden Bewohner gegenüber verpflichtet hat« (Obersatz in einem Sicherungsverfahren, dort nicht angewendet). Zu den Maßnahmen ebenso OGH 3 Ob 268/09x, 24. 2. 2010, bei der Prüfung einer Klausel.

**Modell:** folgt dem OGH, beides als Wertung mit Voreinstellung `offen` (`alleZumutbarenErgriffen`, `ohnePflegezusage`);
`unterlassene_massnahme_kein_grund` zeigt, dass eine ergriffene Maßnahme allein nicht genügt. Wo Wortlaut und Rechtsprechung bei
fehlender Maßnahme auseinandergehen können, bleibt es `offen` (`ohneMassnahmeGenuegt`).

## Nicht modelliert

* § 27b Abs 2 (Gebührenfreiheit), § 27c (Informationspflicht), § 27e Abs 1 (Vertrauensperson, nur als
  Adressat der Abschrift erwähnt), § 27g Abs 2 bis 5 (Treuhandkonto, Verwendung, Rückgabe mit Zinsen,
  unverbindliche Vereinbarungen), § 27h Abs 1 Satz 2 (Bestätigung der Kündigung), § 27i Abs 2 (das
  Gerichtsverfahren und der Beschluss über die Höhe, nur die 14-Tage-Regel als Eingabe) und Abs 3
  (Verständigung des Sozialhilfeträgers).
* Störungen durch Angehörige: Sie laufen über `Grund.sonstiger`. Der OGH verlangt dafür hohe Anforderungen (7 Ob 102/16z, Punkt 7.3);
  Ermahnung und Abhilfe prüft das Modell dort nicht, sie gehören in die Wertung `gleichwertig`.
* Das Heimaufenthaltsgesetz (Freiheitsbeschränkungen) und die Landesheimgesetze; die Klauselkontrolle
  nach § 6 KSchG; das Verhältnis zum Pflegegeld (Taschengeld bei Heimaufenthalt, § 13 BPGG).
* Die Zumutbarkeit nach § 27i Abs 1 Z 3 (Wertung, Parameter `unzumutbar`; das Modell entscheidet sie nicht), die Prüfung, ob die Einrichtung die
  Leistungen im Sinn von § 27d Abs 2 erbringt (der Aufrufer meldet nur, ob die Angabe oder der Hinweis
  im Vertrag steht).
* Der zeitliche Geltungsbereich: Das Modell prüft kein Datum. § 41a Abs 17 KSchG (`NOR40280301`): „Die §§ 27b bis 27i, 28a und 42 in der Fassung des Bundesgesetzes BGBl. I Nr. 12/2004 treten mit 1. Juli 2004 in Kraft. Sie sind nur auf Sachverhalte anzuwenden, die nach diesem Zeitpunkt verwirklicht werden.“
  Auf den Tag des Vertrags stellt der Absatz nicht ab; ob der maßgebliche Sachverhalt später liegt, stellt der Aufrufer fest.
  Für § 27d gelten spätere Übergangsregeln: Abs 1 Z 6 (Offenlegung) und Abs 6 gelten nicht für Verträge, die vor dem 1. Juli
  2007 geschlossen wurden (§ 41a Abs 19), und § 27d in der Fassung BGBl. I Nr. 58/2018 gilt seit 1. August 2018 (Abs 34);
  `fehlend` und `genehmigung` antworten nur nach der geltenden Fassung.
  Der Ausschussbericht (AB 377 BlgNR XXII. GP) hält zu Abs 17 fest, dass sonst keine Rückwirkung auf vor dem 1. 7. 2004 geschlossene Verträge
  stattfindet, und geht von einer Anpassung in angemessener Zeit aus.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 27b, 27d bis 27i KSchG, OGH RS0130860, RS0130861, RS0124338, RS0121719 | `z4_braucht_ermahnung_und_zwei_monate`, `genehmigung_entfaellt_nur_bei_gedecktem_entgelt`, `sprung_bei_vier_tagen`, `erstattung_le_voraus`, `grundLiegtVorW_exakt`, `unterlassene_massnahme_kein_grund`

namespace AustrianLawLean.KSchG.Heimvertrag

open Geltungsbereich (Partei verbrauchergeschaeft)

/-! ## Anwendungsbereich (§ 27b) -/

/-- Ausnahmen von den §§ 27b bis 27i nach § 27b Abs 1 Satz 3. -/
inductive Ausnahme where
  /-- Vertrag über die Übernahme der Pflege und Erziehung von Minderjährigen in Heimen. -/
  | minderjaehrige
  /-- Vertrag über Aufnahme, Pflege und Betreuung in Krankenanstalten oder stationären Einrichtungen
      für medizinische Rehabilitationsmaßnahmen. -/
  | krankenanstaltOderReha
  deriving DecidableEq, Repr

/-- § 27b Abs 1: Die §§ 27b bis 27i gelten für Verträge über Unterkunft, Betreuung und Pflege (dauernd
    oder auch nur vorübergehend) in Einrichtungen, in denen wenigstens drei Menschen aufgenommen
    werden können, sofern keine der beiden Ausnahmen vorliegt. `umfasstAlles` heißt: Der Vertrag
    betrifft Unterkunft, Betreuung und Pflege (das Gesetz nennt sie gemeinsam). -/
def heimvertrag (plaetze : Nat) (umfasstAlles : Bool) (ausnahme : Option Ausnahme) : Bool :=
  decide (3 ≤ plaetze) && umfasstAlles && ausnahme.isNone

/-! ## Inhalt und Form (§ 27d) -/

/-- Ein Mangel im Inhalt des Heimvertrags. -/
inductive Mangel where
  /-- Eine Angabe aus Abs 1 Z `z` fehlt. -/
  | abs1 (z : Nat)
  /-- Eine Angabe oder ein Hinweis aus Abs 2 Z `z` fehlt. -/
  | abs2 (z : Nat)
  /-- Eine Feststellung zu Abs 3 Z `z` fehlt. -/
  | abs3 (z : Nat)
  /-- Abs 4: Die Inhalte sind nicht einfach und verständlich, aber doch umfassend und genau
      umschrieben (Wertung). -/
  | nichtVerstaendlich
  deriving DecidableEq, Repr

/-- Der Inhalt des Heimvertrags: welche Ziffern der Absätze 1 bis 3 im Vertrag stehen. -/
structure Inhalt where
  /-- Abs 1 Z 1 bis 7 (Name, Dauer, Räumlichkeiten, Verpflegung, Grundbetreuung, Entgelt, Beendigung). -/
  abs1 : List Nat
  /-- Abs 2 Z 1 bis 6: Angabe, oder Hinweis, dass der Heimträger die Leistung nicht erbringt,
      vermittelt oder verlangt. -/
  abs2 : List Nat
  /-- Abs 3 Z 1 bis 7: Feststellungen zu den Persönlichkeitsrechten. -/
  abs3 : List Nat
  /-- Abs 4: einfach und verständlich (Wertung). -/
  verstaendlich : Bool := true
  deriving DecidableEq, Repr

/-- Die Ziffern `1 .. n`, die nicht in `l` stehen. -/
def fehlendeZiffern (n : Nat) (l : List Nat) : List Nat :=
  (List.range' 1 n).filter (fun z => !decide (z ∈ l))

/-- § 27d Abs 1 bis 4: Alle Mängel des Inhalts. Leer heißt vollständig. -/
def fehlend (i : Inhalt) : List Mangel :=
  (fehlendeZiffern 7 i.abs1).map Mangel.abs1 ++
  (fehlendeZiffern 6 i.abs2).map Mangel.abs2 ++
  (fehlendeZiffern 7 i.abs3).map Mangel.abs3 ++
  (if i.verstaendlich then [] else [Mangel.nichtVerstaendlich])

/-- § 27d Abs 1 bis 4: Der Inhalt ist vollständig. -/
def vollstaendig (i : Inhalt) : Bool := (fehlend i).isEmpty

/-- § 27d Abs 5: Die Zeitpunkte (Tagesnummern). -/
structure Errichtung where
  /-- Tag der Aufnahme des Heimbewohners. -/
  aufnahmeTag : Nat
  /-- Der Tag, an dem drei Monate ab der Aufnahme enden (vom Aufrufer berechnet). -/
  dreiMonateTag : Nat
  /-- Tag der schriftlichen Errichtung des Heimvertrags; `none`: noch nicht schriftlich errichtet. -/
  errichtetTag : Option Nat
  /-- Das Vertragsverhältnis läuft auf unbestimmte Zeit. -/
  unbefristet : Bool
  deriving DecidableEq, Repr

/-- § 27d Abs 5 Satz 1: Schriftlich bis zur Aufnahme, bei unbestimmter Dauer aber spätestens innerhalb
    von drei Monaten ab der Aufnahme. -/
def formRechtzeitig (e : Errichtung) : Bool :=
  match e.errichtetTag with
  | none => false
  | some t => decide (t ≤ e.aufnahmeTag) || (e.unbefristet && decide (t ≤ e.dreiMonateTag))

/-- Die Seiten des Heimvertrags. -/
inductive Seite where
  | heimbewohner
  | heimtraeger
  deriving DecidableEq, Repr

/-- § 27d Abs 5 Satz 3: Auf den Mangel der Form kann sich nur der Heimbewohner berufen. -/
def kannFormmangelEinwenden : Seite → Bool
  | .heimbewohner => true
  | .heimtraeger => false

/-- Ob das Gericht für den Heimvertrag eines Erwachsenenvertreters genehmigen muss. -/
inductive Genehmigung where
  /-- § 27d Abs 6: Die gerichtliche Genehmigung entfällt. -/
  | entfaellt
  /-- § 27d Abs 6 greift nicht; es gelten die allgemeinen Regeln der Erwachsenenvertretung (ob
      danach eine Genehmigung nötig ist, ist hier nicht entschieden). -/
  | richtetSichNachAllgemeinenRegeln
  deriving DecidableEq, Repr

/-- § 27d Abs 6: Die Genehmigung entfällt, wenn der Heimvertrag die inhaltlichen und formellen
    Voraussetzungen der Abs 1 bis 5 erfüllt und das Entgelt in den Einkommens- und
    Vermögensverhältnissen Deckung findet oder durch die Sozialhilfe getragen wird. -/
def genehmigung (i : Inhalt) (e : Errichtung) (entgeltGedeckt sozialhilfeTraegt : Bool) : Genehmigung :=
  if vollstaendig i && formRechtzeitig e && (entgeltGedeckt || sozialhilfeTraegt) then .entfaellt
  else .richtetSichNachAllgemeinenRegeln

/-! ## Ermahnung (§ 27e Abs 2) -/

/-- Die Ermahnung des Heimträgers nach § 27e Abs 2. -/
structure Ermahnung where
  /-- Der Träger hat den Bewohner ermahnt und auf die möglichen Folgen hingewiesen. -/
  ermahntMitHinweis : Bool
  /-- Vertreter und Vertrauensperson sind zum Termin unter Bekanntgabe des Grundes mit
      eingeschriebenem Brief geladen worden. -/
  vertreterUndVertrauenspersonGeladen : Bool
  /-- Abschrift der Ermahnung unverzüglich ausgefolgt oder mit eingeschriebenem Brief übersandt. -/
  abschriftUebergeben : Bool
  deriving DecidableEq, Repr

/-- § 27e Abs 2: Die Ermahnung ist ordnungsgemäß. -/
def Ermahnung.ordnungsgemaess (e : Ermahnung) : Bool :=
  e.ermahntMitHinweis && e.vertreterUndVertrauenspersonGeladen && e.abschriftUebergeben

/-! ## Entgelt (§ 27f), Kaution (§ 27g) -/

/-- § 27f Satz 2, **Lesart A** (siehe Befunde): Bei einer Abwesenheit von mehr als drei Tagen mindert sich
    das Entgelt um die Ersparnis (je Tag in Cent) für die gesamte Abwesenheit. -/
def abwesenheitsMinderung (abwesendTage ersparnisTagCent : Nat) : Nat :=
  if 3 < abwesendTage then abwesendTage * ersparnisTagCent else 0

/-- § 27f Satz 2, **Lesart B**: Die Ersparnis wird nur für die Tage ab dem vierten Tag der Abwesenheit
    gemindert (die ersten drei Tage zählen nicht mit). Bei höchstens drei Tagen null. -/
def abwesenheitsMinderungAbVierterTag (abwesendTage ersparnisTagCent : Nat) : Nat :=
  (abwesendTage - 3) * ersparnisTagCent

/-- § 27f Satz 1: Minderung bei Mängeln „entsprechend der Dauer und Schwere“. Die Schwere
    (Promille des Entgelts für die Dauer des Mangels) ist Wertung und daher Parameter; die Minderung ist
    anteilig nach Tagen der Abrechnungsperiode. -/
def maengelMinderung (entgeltCent schwerePermille dauerTage periodeTage : Nat) : Nat :=
  entgeltCent * schwerePermille * dauerTage / (1000 * periodeTage)

/-- § 27g Abs 1: Höchstbetrag der Kaution in Cent: ein Monatsentgelt, bei Entgelt ganz oder teilweise
    vom Träger der Sozialhilfe 300 Euro. -/
def kautionHoechst (sozialhilfe : Bool) (monatsentgeltCent : Nat) : Nat :=
  if sozialhilfe then 30000 else monatsentgeltCent

/-- Lesart zu § 27g Abs 1 Satz 1 bei Entgelt (auch teilweise) vom Träger der Sozialhilfe: Tritt der Betrag von 300 Euro an die Stelle des Monatsentgelts oder kommt er hinzu? Das Gesetz sagt es nicht, keine Entscheidung. -/
inductive LesartKaution where
  /-- A: Das Monatsentgelt bleibt Obergrenze; bei Sozialhilfe gilt zusätzlich höchstens 300 Euro (das Kleinere von beiden). -/
  | monatsentgeltUndGrenze
  /-- B: Bei Sozialhilfe gilt allein 300 Euro. -/
  | nurGrenze
  deriving DecidableEq, Repr

/-- § 27g Abs 1 Satz 1 nach Lesart `l`: Höchstbetrag der Kaution in Cent. Ohne Sozialhilfe ein Monatsentgelt in beiden Lesarten. -/
def kautionHoechstL (l : LesartKaution) (sozialhilfe : Bool) (monatsentgeltCent : Nat) : Nat :=
  if sozialhilfe then
    match l with
    | .monatsentgeltUndGrenze => min monatsentgeltCent 30000
    | .nurGrenze => 30000
  else monatsentgeltCent

/-- Die Voreinstellung `kautionHoechst` ist Lesart B (`nurGrenze`). -/
theorem kautionHoechst_ist_nurGrenze (sh : Bool) (e : Nat) : kautionHoechst sh e = kautionHoechstL .nurGrenze sh e := by
  simp [kautionHoechst, kautionHoechstL]

/-- **Befund (Lesarten zu § 27g Abs 1):** Die Lesarten weichen genau dann ab, wenn Sozialhilfe geleistet wird und das Monatsentgelt unter 300 Euro liegt; dann ist A kleiner. -/
theorem lesarten_kaution_weichen_ab_gdw (sh : Bool) (e : Nat) :
    kautionHoechstL .monatsentgeltUndGrenze sh e ≠ kautionHoechstL .nurGrenze sh e ↔ sh = true ∧ e < 30000 := by
  cases sh <;> simp [kautionHoechstL] <;> omega

/-- Die Lesart A ist nie höher als B. -/
theorem kaution_a_le_b (sh : Bool) (e : Nat) :
    kautionHoechstL .monatsentgeltUndGrenze sh e ≤ kautionHoechstL .nurGrenze sh e := by
  cases sh <;> simp [kautionHoechstL] <;> omega

/-- Beispiel (Grenzen, beide Lesarten): Bei Sozialhilfe und 200 Euro Monatsentgelt sind 250 Euro Kaution nach B zulässig, nach A nicht; bei 299,99 Euro Entgelt weichen sie noch ab (29 999 gegen 30 000 Cent), bei genau 300 Euro und darüber sind sie gleich; ohne Sozialhilfe ist 250 Euro bei 200 Euro Entgelt in beiden Lesarten unzulässig. -/
theorem lesarten_kaution_beispiel :
    kautionHoechstL .monatsentgeltUndGrenze true 20000 = 20000 ∧ kautionHoechstL .nurGrenze true 20000 = 30000 ∧
    kautionHoechstL .monatsentgeltUndGrenze true 29999 = 29999 ∧ kautionHoechstL .nurGrenze true 29999 = 30000 ∧
    kautionHoechstL .monatsentgeltUndGrenze true 30000 = 30000 ∧ kautionHoechstL .nurGrenze true 30000 = 30000 ∧
    kautionHoechstL .monatsentgeltUndGrenze true 300000 = 30000 ∧ kautionHoechstL .nurGrenze true 300000 = 30000 ∧
    kautionHoechstL .monatsentgeltUndGrenze false 20000 = 20000 ∧ kautionHoechstL .nurGrenze false 20000 = 20000 := by
  decide

/-- § 27g Abs 1: Die verlangte Kaution ist zulässig. **Achtung, Lesart:** Das Ergebnis rechnet mit `kautionHoechst`, also mit Lesart B (`nurGrenze`); bei Sozialhilfe und einem Monatsentgelt unter 300 Euro hängt es an dieser Lesart (siehe `kautionZulaessigL`). -/
def kautionZulaessig (sozialhilfe : Bool) (monatsentgeltCent kautionCent : Nat) : Bool :=
  decide (kautionCent ≤ kautionHoechst sozialhilfe monatsentgeltCent)

/-- § 27g Abs 1 nach Lesart `l`: Die verlangte Kaution ist zulässig. -/
def kautionZulaessigL (l : LesartKaution) (sozialhilfe : Bool) (monatsentgeltCent kautionCent : Nat) : Bool :=
  decide (kautionCent ≤ kautionHoechstL l sozialhilfe monatsentgeltCent)

/-- `kautionZulaessig` ist Lesart B. -/
theorem kautionZulaessig_ist_nurGrenze (sh : Bool) (e k : Nat) : kautionZulaessig sh e k = kautionZulaessigL .nurGrenze sh e k := by
  simp [kautionZulaessig, kautionZulaessigL, kautionHoechst_ist_nurGrenze]

/-- Beispiel (Grenzen, beide Lesarten): Bei Sozialhilfe und 200 Euro Monatsentgelt ist eine Kaution von 200 Euro in beiden Lesarten zulässig, von 200,01 Euro nur nach B (bis 300 Euro), von 300,01 Euro in keiner. -/
theorem kautionZulaessigL_beispiel :
    kautionZulaessigL .monatsentgeltUndGrenze true 20000 20000 = true ∧ kautionZulaessigL .nurGrenze true 20000 20000 = true ∧
    kautionZulaessigL .monatsentgeltUndGrenze true 20000 20001 = false ∧ kautionZulaessigL .nurGrenze true 20000 20001 = true ∧
    kautionZulaessigL .nurGrenze true 20000 30000 = true ∧ kautionZulaessigL .nurGrenze true 20000 30001 = false := by
  decide

/-! ## Beendigung (§§ 27h, 27i) -/

/-- § 27h Abs 1: Kündigung durch den Heimbewohner. Das Vertragsverhältnis endet mit dem Ende des
    Monats nach dem Monat der Kündigung (Monatsnummer des Kündigungsmonats plus Frist von einem Monat;
    die sofortige Kündigung aus wichtigem Grund bleibt unberührt und ist nicht modelliert). -/
def endeNachKuendigungBewohner (kuendigungsMonat : Nat) : Nat := kuendigungsMonat + 1

/-- § 27h Abs 2 Satz 2: Anteilige Erstattung des im Voraus gezahlten Entgelts nach dem Tod, in Cent;
    `periodeTage` ist die Länge des vorausbezahlten Zeitraums, `genutzteTage` die Tage bis zum Tod. -/
def erstattungBeiTod (vorausCent periodeTage genutzteTage : Nat) : Nat :=
  vorausCent * (periodeTage - genutzteTage) / periodeTage

/-- Der Grund der Kündigung durch den Heimträger (§ 27i Abs 1). -/
inductive Grund where
  /-- Z 1: Betrieb eingestellt oder wesentlich eingeschränkt. -/
  | betriebEingestellt
  /-- Z 2: Gesundheitszustand so verändert, dass die gebotene Betreuung und Pflege nicht mehr möglich ist. -/
  | gesundheit
  /-- Z 3: Fortgesetzte schwere Störung trotz Ermahnung und zumutbarer Abhilfe. -/
  | stoerung
  /-- Z 4: Zahlungsverzug von mindestens zwei Monaten trotz Ermahnung. -/
  | zahlungsverzug
  /-- Nicht geregelter, aber gleich bedeutsamer wichtiger Grund (RS0130860). -/
  | sonstiger
  /-- Kein Grund angegeben. -/
  | keiner
  deriving DecidableEq, Repr

/-- Die Kündigung durch den Heimträger. Die Wertungen sind Parameter. -/
structure Kuendigung where
  /-- Der geltend gemachte Grund. -/
  grund : Grund
  /-- Die Kündigung ist schriftlich erklärt. -/
  schriftlich : Bool := true
  /-- Die Gründe sind in der Kündigung angegeben. -/
  gruendeAngegeben : Bool := true
  /-- Die Ermahnung (Z 3: wegen der Störung, Z 4: nach Eintritt der Fälligkeit). -/
  ermahnung : Option Ermahnung := none
  /-- Z 3 (Tatsache, Pflichtfeld seit AP 209c Gruppe 8, früher `Bool := false`): Der Träger hat Maßnahmen zur Abhilfe der
      Störung ergriffen. Ob es alle zumutbaren waren, ist die Wertung `alleZumutbarenErgriffen` (Issue #873). -/
  abhilfeErgriffen : Bool
  /-- Z 3 (Wertung, Voreinstellung `offen`, Issue #873): Der Träger hat alle ihm zumutbaren Maßnahmen gegen die Störung
      ergriffen (ErläutRV 202 BlgNR XXII. GP, zu § 27i). `ja` auch, wenn keine Maßnahme zumutbar war; ob das bei
      `abhilfeErgriffen = false` genügt, sagt `ohneMassnahmeGenuegt`. Nach dem Justizausschuss (AB 377 BlgNR XXII. GP) gehört
      im Allgemeinen die Sorge für eine entsprechende medizinische, psychotherapeutische oder psychologische Behandlung dazu.
      Zählt nur bei einer Störung (`Grund.stoerung`). -/
  alleZumutbarenErgriffen : Grundlagen.Wertung.Wertung := .offen
  /-- Z 3 (offene Lesart, Voreinstellung `offen`): Ohne eine einzige ergriffene Maßnahme kann der Grund vorliegen, wenn keine
      zumutbar war (`ja`, eigener Schluss aus ‚alle zumutbaren‘), oder nicht (`nein`, Wortlaut ‚ergriffenen‘). Ohne Wirkung, wenn
      `abhilfeErgriffen = true`. -/
  ohneMassnahmeGenuegt : Grundlagen.Wertung.Wertung := .offen
  /-- Z 3 (Wertung, Voreinstellung `offen`): Keine vertragliche Zusage besonderer Pflegeleistungen an den Bewohner steht der
      Kündigung entgegen (ErläutRV 202 BlgNR XXII. GP, zu § 27i, ‚Zum vierten‘; nicht im Wortlaut). -/
  ohnePflegezusage : Grundlagen.Wertung.Wertung := .offen
  /-- Z 3: Der Heimbewohner stört weiter derart schwer, dass die Fortsetzung nicht mehr zugemutet
      werden kann (Wertung; Grad der Zumutbarkeit stark angehoben, RS0130861; Voreinstellung `offen`, nicht entschieden;
      seit AP 209c `Wertung`, früher `Bool := false`). -/
  unzumutbar : Grundlagen.Wertung.Wertung := .offen
  /-- Z 4: Monate des Zahlungsverzugs. -/
  verzugMonate : Nat := 0
  /-- `sonstiger`: Das Gericht wertet den Grund als gleich bedeutsam (RS0130860; Wertung, Voreinstellung `offen`, nicht
      entschieden; seit AP 209c Gruppe 7 `Wertung`, früher `Bool := false`). -/
  gleichwertig : Grundlagen.Wertung.Wertung := .offen
  /-- Monatsnummer des Monats, in dem gekündigt wird. -/
  kuendigungsMonat : Nat
  deriving DecidableEq, Repr

/-- Der Grund liegt nach den Tatbeständen des § 27i Abs 1 vor, als `Wertung`: Bei Z 3 Kleene-„und“ aus der ordnungsgemäßen
    Ermahnung und den Wertungen `alleZumutbarenErgriffen`, `ohnePflegezusage` und `unzumutbar` (Fortsetzung nicht mehr
    zumutbar) sowie ‚eine Maßnahme ergriffen oder ohne Maßnahme genügt‘ (`abhilfeErgriffen`, `ohneMassnahmeGenuegt`): Steht ein
    Glied auf `nein`, ist das Ergebnis `nein`, auch bei offenen Wertungen; sind alle `ja`, ist es `ja`, sonst `offen`. Bei
    `sonstiger` entscheidet die Wertung `gleichwertig` (RS0130860). Die übrigen Tatbestände sind aus den Tatsachen
    entschieden. -/
def grundLiegtVorW (k : Kuendigung) : Grundlagen.Wertung.Wertung :=
  match k.grund with
  | .betriebEingestellt => .ja
  | .gesundheit => .ja
  | .stoerung =>
      Grundlagen.Wertung.Wertung.und
        (Grundlagen.Wertung.Wertung.ofBool
          (match k.ermahnung with | some e => e.ordnungsgemaess | none => false))
        (Grundlagen.Wertung.Wertung.und k.alleZumutbarenErgriffen
          (Grundlagen.Wertung.Wertung.und
            (Grundlagen.Wertung.Wertung.oder (Grundlagen.Wertung.Wertung.ofBool k.abhilfeErgriffen)
              k.ohneMassnahmeGenuegt)
            (Grundlagen.Wertung.Wertung.und k.ohnePflegezusage k.unzumutbar)))
  | .zahlungsverzug =>
      Grundlagen.Wertung.Wertung.ofBool
        ((match k.ermahnung with | some e => e.ordnungsgemaess | none => false) && decide (2 ≤ k.verzugMonate))
  | .sonstiger => k.gleichwertig
  | .keiner => .nein

/-- Es steht fest, dass der Grund nach § 27i Abs 1 vorliegt (`grundLiegtVorW = ja`). `false` heißt **nicht** „liegt nicht vor“:
    bei offener Zumutbarkeit (Z 3) ist es auch `false`; ob der Grund fehlt oder nur nicht feststeht, sagt `grundLiegtVorW`. -/
def grundFeststehend (k : Kuendigung) : Bool := decide (grundLiegtVorW k = .ja)

/-- **Satz:** `grundFeststehend` ist genau dann wahr, wenn `grundLiegtVorW` `ja` ist (nicht bei `nein` und nicht bei `offen`). -/
theorem grundFeststehend_iff (k : Kuendigung) : grundFeststehend k = true ↔ grundLiegtVorW k = .ja := by
  simp [grundFeststehend]

/-- § 27i Abs 1: Kündigungsfrist in Monaten: drei bei Z 1, sonst einer. -/
def frist (g : Grund) : Nat :=
  match g with
  | .betriebEingestellt => 3
  | _ => 1

/-- Ergebnis der Kündigung durch den Heimträger. -/
inductive Ergebnis where
  /-- Schriftform oder Angabe der Gründe fehlt (§ 27i Abs 1 Satz 1). -/
  | formMangel
  /-- Es liegt kein wichtiger Grund vor; die Kündigung ist nach § 27i Abs 1 nicht zulässig. -/
  | keinWichtigerGrund
  /-- Schriftform und Angabe der Gründe sind gewahrt, kein Glied von `grundLiegtVorW` steht auf `nein`, aber mindestens eine
      Wertung, auf die es ankommt, ist `offen` (bei Z 3 `alleZumutbarenErgriffen`, `ohnePflegezusage`, `unzumutbar` und, wenn
      keine Maßnahme ergriffen wurde, `ohneMassnahmeGenuegt`; bei einem sonstigen Grund `gleichwertig`; AP 209c, Issue #873):
      weder zulässig noch unzulässig, kein Ende berechnet. -/
  | wichtigerGrundOffen
  /-- Zulässig; das Vertragsverhältnis endet zum Ende dieses Monats (Monatsnummer). -/
  | zulaessigZumEnde (monat : Nat)
  deriving DecidableEq, Repr

/-- § 27i Abs 1: Prüfung der Kündigung durch den Heimträger. Zuerst die Form (Schriftform, Gründe angegeben: `formMangel`),
    dann der Grund (`grundLiegtVorW`): `nein` ergibt `keinWichtigerGrund` (auch wenn eine Wertung offen ist, aber eine Tatsache
    fehlt oder eine andere Wertung verneint ist), `ja` das Ende `zulaessigZumEnde`, `offen` den Ausgang `wichtigerGrundOffen`. -/
def pruefeKuendigung (k : Kuendigung) : Ergebnis :=
  if !k.schriftlich || !k.gruendeAngegeben then .formMangel
  else match grundLiegtVorW k with
    | .nein => .keinWichtigerGrund
    | .offen => .wichtigerGrundOffen
    | .ja => .zulaessigZumEnde (k.kuendigungsMonat + frist k.grund)

/-- § 27i Abs 2 Satz 2: Eine auf Z 4 gestützte Kündigung ist unwirksam, wenn der Rückstand binnen 14
    Tagen nach Rechtskraft des Beschlusses über die Höhe entrichtet wird. -/
def z4UnwirksamDurchZahlung (tageNachRechtskraft : Nat) (rueckstandBeglichen : Bool) : Bool :=
  rueckstandBeglichen && decide (tageNachRechtskraft ≤ 14)

/-! ## Anschluss an den Verbraucherbegriff -/

/-- Ein Heimvertrag zwischen Träger und Bewohner ist ein Verbrauchergeschäft im Sinn des § 1 KSchG
    (Anwendung: dann gilt neben den §§ 27b ff das ganze I. Hauptstück, etwa § 6). -/
def heimvertragIstVerbrauchergeschaeft (traeger bewohner : Partei) : Bool :=
  verbrauchergeschaeft traeger bewohner false

/-! ## Sätze -/

/-- Hilfssatz: Eine Ziffernliste ist genau dann vollständig, wenn jede Ziffer von 1 bis n darin steht. -/
theorem fehlendeZiffern_leer_iff (n : Nat) (l : List Nat) :
    fehlendeZiffern n l = [] ↔ ∀ z, 1 ≤ z → z < 1 + n → z ∈ l := by
  unfold fehlendeZiffern
  rw [List.filter_eq_nil_iff]
  constructor
  · intro h z h1 h2
    have := h z (List.mem_range'_1.2 ⟨h1, by omega⟩)
    simpa using this
  · intro h z hz
    have hz' := List.mem_range'_1.1 hz
    simpa using h z hz'.1 (by omega)

/-- Ein vollständiger Inhalt enthält alle sieben Angaben des Abs 1. -/
theorem vollstaendig_enthaelt_abs1 (i : Inhalt) (h : vollstaendig i = true) :
    ∀ z, 1 ≤ z → z ≤ 7 → z ∈ i.abs1 := by
  intro z h1 h2
  have h0 : fehlend i = [] := by simpa [vollstaendig, List.isEmpty_iff] using h
  have h3 : fehlendeZiffern 7 i.abs1 = [] := by
    simp only [fehlend, List.append_eq_nil_iff, List.map_eq_nil_iff] at h0
    exact h0.1.1.1
  exact (fehlendeZiffern_leer_iff 7 i.abs1).1 h3 z h1 (by omega)

/-- Ein vollständiger Inhalt ist verständlich (Abs 4). -/
theorem vollstaendig_verstaendlich (i : Inhalt) (h : vollstaendig i = true) : i.verstaendlich = true := by
  cases hv : i.verstaendlich
  · simp [vollstaendig, fehlend, hv] at h
  · rfl

/-- § 27d Abs 5 Satz 3: Der Heimträger kann den Formmangel nie einwenden, der Heimbewohner immer. -/
theorem formmangel_nur_bewohner (s : Seite) : kannFormmangelEinwenden s = true ↔ s = .heimbewohner := by
  cases s <;> simp [kannFormmangelEinwenden]

/-- § 27d Abs 6: Die Genehmigung entfällt nur, wenn Inhalt vollständig, Form rechtzeitig und das Entgelt
    gedeckt oder von der Sozialhilfe getragen ist. -/
theorem genehmigung_entfaellt_nur_bei_gedecktem_entgelt (i : Inhalt) (e : Errichtung) (g s : Bool)
    (h : genehmigung i e g s = .entfaellt) :
    vollstaendig i = true ∧ formRechtzeitig e = true ∧ (g = true ∨ s = true) := by
  unfold genehmigung at h
  split at h
  · rename_i hc
    simp only [Bool.and_eq_true, Bool.or_eq_true] at hc
    exact ⟨hc.1.1, hc.1.2, hc.2⟩
  · cases h

/-- Eine Kündigung des Trägers ohne Grund, ohne Schriftform oder ohne Angabe der Gründe ist nie
    zulässig: `zulaessigZumEnde` gibt es nur bei Schriftform, angegebenen Gründen und feststehendem Grund
    (`grundLiegtVorW = ja`). -/
theorem zulaessig_braucht_form_und_grund (k : Kuendigung) (m : Nat)
    (h : pruefeKuendigung k = .zulaessigZumEnde m) :
    k.schriftlich = true ∧ k.gruendeAngegeben = true ∧ grundLiegtVorW k = .ja := by
  unfold pruefeKuendigung at h
  by_cases h1 : (!k.schriftlich || !k.gruendeAngegeben) = true
  · simp [h1] at h
  simp only [h1, Bool.false_eq_true, ↓reduceIte] at h
  simp only [Bool.or_eq_true, Bool.not_eq_true', not_or] at h1
  refine ⟨by simpa using h1.1, by simpa using h1.2, ?_⟩
  cases hg : grundLiegtVorW k <;> simp [hg] at h
  rfl

/-- Z 4: Zulässig nur mit ordnungsgemäßer Ermahnung und mindestens zwei Monaten Rückstand. -/
theorem z4_braucht_ermahnung_und_zwei_monate (k : Kuendigung) (m : Nat) (hg : k.grund = .zahlungsverzug)
    (h : pruefeKuendigung k = .zulaessigZumEnde m) :
    2 ≤ k.verzugMonate ∧ ∃ e, k.ermahnung = some e ∧ e.ordnungsgemaess = true := by
  have hv := (zulaessig_braucht_form_und_grund k m h).2.2
  simp only [grundLiegtVorW, hg] at hv
  cases hm : k.ermahnung with
  | none => simp [hm, Grundlagen.Wertung.Wertung.ofBool] at hv
  | some e =>
    cases hq : (e.ordnungsgemaess && decide (2 ≤ k.verzugMonate)) <;>
      simp_all [Grundlagen.Wertung.Wertung.ofBool]

/-- Die Frist beträgt nur bei Betriebseinstellung drei Monate, sonst einen Monat; sie ist nie kürzer
    als einen Monat. -/
theorem frist_drei_monate_nur_z1 (g : Grund) : (frist g = 3 ↔ g = .betriebEingestellt) ∧ 1 ≤ frist g := by
  cases g <;> simp [frist]

/-- Bei zulässiger Kündigung endet das Vertragsverhältnis frühestens ein Monat nach dem Kündigungsmonat. -/
theorem ende_mindestens_einen_monat_spaeter (k : Kuendigung) (m : Nat)
    (h : pruefeKuendigung k = .zulaessigZumEnde m) : k.kuendigungsMonat + 1 ≤ m := by
  unfold pruefeKuendigung at h
  split at h
  · cases h
  cases hg : grundLiegtVorW k <;> simp only [hg] at h
  · simp only [Ergebnis.zulaessigZumEnde.injEq] at h
    have := (frist_drei_monate_nur_z1 k.grund).2
    omega
  all_goals cases h

/-- Abwesenheit bis zu drei Tage mindert nichts. -/
theorem bis_drei_tage_keine_minderung (t e : Nat) (h : t ≤ 3) : abwesenheitsMinderung t e = 0 := by
  simp [abwesenheitsMinderung]
  omega

/-- Die Minderung wächst mit der Dauer der Abwesenheit (bei gleicher Ersparnis je Tag). -/
theorem abwesenheit_monoton (t t' e : Nat) (h : t ≤ t') :
    abwesenheitsMinderung t e ≤ abwesenheitsMinderung t' e := by
  unfold abwesenheitsMinderung
  split <;> split
  · exact Nat.mul_le_mul_right e h
  · omega
  · exact Nat.zero_le _
  · exact Nat.le_refl _

/-- Der Sprung bei vier Tagen: Drei Tage 0, vier Tage vier Tagesersparnisse (Lesart). -/
theorem sprung_bei_vier_tagen (e : Nat) :
    abwesenheitsMinderung 3 e = 0 ∧ abwesenheitsMinderung 4 e = 4 * e := by
  simp [abwesenheitsMinderung]

/-- Die beiden Lesarten des § 27f Satz 2: Bei mehr als drei Tagen mindert Lesart A um genau drei
    Tagesersparnisse mehr als Lesart B; bis zu drei Tagen sind beide null. -/
theorem lesarten_unterschied (t e : Nat) :
    (3 < t → abwesenheitsMinderung t e = abwesenheitsMinderungAbVierterTag t e + 3 * e) ∧
    (t ≤ 3 → abwesenheitsMinderung t e = 0 ∧ abwesenheitsMinderungAbVierterTag t e = 0) := by
  unfold abwesenheitsMinderung abwesenheitsMinderungAbVierterTag
  constructor
  · intro h
    simp only [h, ↓reduceIte]
    have : t = (t - 3) + 3 := by omega
    rw [this, Nat.add_sub_cancel]
    rw [Nat.add_mul]
  · intro h
    have h' : ¬ 3 < t := by omega
    simp only [h', ↓reduceIte, true_and]
    have : t - 3 = 0 := by omega
    simp [this]

/-- Die Minderung wegen Mängeln übersteigt nie das Entgelt, wenn die Schwere höchstens 1000 Promille
    beträgt und die Dauer höchstens die Periode. -/
theorem maengelMinderung_le_entgelt (e s d p : Nat) (hs : s ≤ 1000) (hd : d ≤ p) :
    maengelMinderung e s d p ≤ e := by
  unfold maengelMinderung
  apply Nat.div_le_of_le_mul
  have h1 : s * d ≤ 1000 * p := Nat.mul_le_mul hs hd
  calc e * s * d = e * (s * d) := Nat.mul_assoc _ _ _
    _ ≤ e * (1000 * p) := Nat.mul_le_mul_left e h1
    _ = 1000 * p * e := Nat.mul_comm _ _

/-- Die Erstattung bei Tod übersteigt nie die Vorauszahlung. -/
theorem erstattung_le_voraus (v p g : Nat) : erstattungBeiTod v p g ≤ v := by
  unfold erstattungBeiTod
  apply Nat.div_le_of_le_mul
  calc v * (p - g) ≤ v * p := Nat.mul_le_mul_left v (Nat.sub_le _ _)
    _ = p * v := Nat.mul_comm _ _

/-- Wurde der ganze vorausbezahlte Zeitraum genutzt, gibt es nichts zu erstatten. -/
theorem nichts_erstatten_nach_vollem_zeitraum (v p g : Nat) (h : p ≤ g) : erstattungBeiTod v p g = 0 := by
  simp [erstattungBeiTod, Nat.sub_eq_zero_of_le h]

/-- Bei Entgelten ab 300 Euro im Monat ist die Kaution bei Sozialhilfe nie höher als sonst. -/
theorem kaution_sozialhilfe_nie_hoeher (e : Nat) (h : 30000 ≤ e) :
    kautionHoechst true e ≤ kautionHoechst false e := by
  simp [kautionHoechst]
  omega

/-! ## Nicht-Leerheit: Beispiele -/

/-- Ein vollständiger Inhalt. -/
def vollerInhalt : Inhalt :=
  { abs1 := [1, 2, 3, 4, 5, 6, 7], abs2 := [1, 2, 3, 4, 5, 6], abs3 := [1, 2, 3, 4, 5, 6, 7] }

theorem anwendungsbereich_beispiele :
    heimvertrag 40 true none = true ∧
    heimvertrag 3 true none = true ∧
    heimvertrag 2 true none = false ∧
    heimvertrag 40 true (some .minderjaehrige) = false ∧
    heimvertrag 40 true (some .krankenanstaltOderReha) = false ∧
    heimvertrag 40 false none = false := by
  decide

theorem inhalt_beispiele :
    vollstaendig vollerInhalt = true ∧
    fehlend { vollerInhalt with abs1 := [1, 2, 3, 4, 5, 7] } = [Mangel.abs1 6] ∧
    fehlend { vollerInhalt with abs3 := [1, 2, 3], verstaendlich := false }
      = [Mangel.abs3 4, Mangel.abs3 5, Mangel.abs3 6, Mangel.abs3 7, Mangel.nichtVerstaendlich] := by
  decide

/-- Aufnahme am Tag 100, drei Monate später am Tag 191. -/
def errichtung : Errichtung := { aufnahmeTag := 100, dreiMonateTag := 191, errichtetTag := some 100, unbefristet := true }

theorem form_beispiele :
    formRechtzeitig errichtung = true ∧
    formRechtzeitig { errichtung with errichtetTag := some 150 } = true ∧
    formRechtzeitig { errichtung with errichtetTag := some 150, unbefristet := false } = false ∧
    formRechtzeitig { errichtung with errichtetTag := some 192 } = false ∧
    formRechtzeitig { errichtung with errichtetTag := none } = false ∧
    kannFormmangelEinwenden .heimbewohner = true ∧ kannFormmangelEinwenden .heimtraeger = false := by
  decide

theorem genehmigung_beispiele :
    genehmigung vollerInhalt errichtung true false = .entfaellt ∧
    genehmigung vollerInhalt errichtung false true = .entfaellt ∧
    genehmigung vollerInhalt errichtung false false = .richtetSichNachAllgemeinenRegeln ∧
    genehmigung { vollerInhalt with abs1 := [] } errichtung true false = .richtetSichNachAllgemeinenRegeln ∧
    genehmigung vollerInhalt { errichtung with errichtetTag := none } true false
      = .richtetSichNachAllgemeinenRegeln := by
  decide

/-- Eine ordnungsgemäße Ermahnung. -/
def ermahnungOk : Ermahnung :=
  { ermahntMitHinweis := true, vertreterUndVertrauenspersonGeladen := true, abschriftUebergeben := true }

theorem ermahnung_beispiele :
    ermahnungOk.ordnungsgemaess = true ∧
    { ermahnungOk with vertreterUndVertrauenspersonGeladen := false }.ordnungsgemaess = false := by
  decide

theorem kuendigung_alle_ausgaenge :
    -- Z 1: Betriebseinstellung, drei Monate
    pruefeKuendigung { grund := .betriebEingestellt, abhilfeErgriffen := false, kuendigungsMonat := 5 } = .zulaessigZumEnde 8 ∧
    -- Z 2: Gesundheitszustand, ein Monat
    pruefeKuendigung { grund := .gesundheit, abhilfeErgriffen := false, kuendigungsMonat := 5 } = .zulaessigZumEnde 6 ∧
    -- Z 4: zwei Monate Verzug mit Ermahnung
    pruefeKuendigung { grund := .zahlungsverzug, abhilfeErgriffen := false, ermahnung := some ermahnungOk, verzugMonate := 2,
                       kuendigungsMonat := 5 } = .zulaessigZumEnde 6 ∧
    -- nur ein Monat Verzug
    pruefeKuendigung { grund := .zahlungsverzug, abhilfeErgriffen := false, ermahnung := some ermahnungOk, verzugMonate := 1,
                       kuendigungsMonat := 5 } = .keinWichtigerGrund ∧
    -- zwei Monate Verzug, aber keine Ermahnung
    pruefeKuendigung { grund := .zahlungsverzug, abhilfeErgriffen := false, verzugMonate := 3, kuendigungsMonat := 5 } = .keinWichtigerGrund ∧
    -- Z 3: Störung mit Ermahnung, zumutbarer Abhilfe und Unzumutbarkeit
    pruefeKuendigung { grund := .stoerung, ermahnung := some ermahnungOk, abhilfeErgriffen := true,
                       alleZumutbarenErgriffen := .ja, ohnePflegezusage := .ja, unzumutbar := .ja,
                       kuendigungsMonat := 5 } = .zulaessigZumEnde 6 ∧
    -- Störung, aber nicht unzumutbar
    pruefeKuendigung { grund := .stoerung, ermahnung := some ermahnungOk, abhilfeErgriffen := true,
                       alleZumutbarenErgriffen := .ja, ohnePflegezusage := .ja, unzumutbar := .nein, kuendigungsMonat := 5 } = .keinWichtigerGrund ∧
    -- sonstiger Grund nur, wenn das Gericht ihn als gleichwertig wertet
    pruefeKuendigung { grund := .sonstiger, abhilfeErgriffen := false, gleichwertig := .ja, kuendigungsMonat := 5 } = .zulaessigZumEnde 6 ∧
    pruefeKuendigung { grund := .sonstiger, abhilfeErgriffen := false, gleichwertig := .nein, kuendigungsMonat := 5 } = .keinWichtigerGrund ∧
    pruefeKuendigung { grund := .sonstiger, abhilfeErgriffen := false, kuendigungsMonat := 5 } = .wichtigerGrundOffen ∧
    pruefeKuendigung { grund := .keiner, abhilfeErgriffen := false, kuendigungsMonat := 5 } = .keinWichtigerGrund ∧
    -- Form
    pruefeKuendigung { grund := .gesundheit, abhilfeErgriffen := false, schriftlich := false, kuendigungsMonat := 5 } = .formMangel ∧
    pruefeKuendigung { grund := .gesundheit, abhilfeErgriffen := false, gruendeAngegeben := false, kuendigungsMonat := 5 } = .formMangel := by
  decide

theorem z4_zahlung_beispiele :
    z4UnwirksamDurchZahlung 14 true = true ∧ z4UnwirksamDurchZahlung 15 true = false ∧
    z4UnwirksamDurchZahlung 3 false = false := by
  decide

/-- Issue #46: Die Klausel aus 3 Ob 180/08d (3,04 Euro je Tag, siehe Rechtsprechung) bei zehn Tagen
    Abwesenheit: Lesart A mindert um 10 Tage, Lesart B um 7 Tage; bei genau drei Tagen mindern beide nichts,
    bei vier Tagen unterscheiden sie sich um drei Tagesersparnisse. Welche Lesart gilt, hat der OGH nicht
    entschieden (Parteivorbringen in 3 Ob 180/08d). -/
theorem lesarten_klausel_beispiel :
    abwesenheitsMinderung 10 304 = 3040 ∧ abwesenheitsMinderungAbVierterTag 10 304 = 2128 ∧
    abwesenheitsMinderung 3 304 = 0 ∧ abwesenheitsMinderungAbVierterTag 3 304 = 0 ∧
    abwesenheitsMinderung 4 304 = 1216 ∧ abwesenheitsMinderungAbVierterTag 4 304 = 304 := by
  decide

theorem entgelt_beispiele :
    abwesenheitsMinderung 3 2000 = 0 ∧ abwesenheitsMinderung 10 2000 = 20000 ∧
    abwesenheitsMinderungAbVierterTag 3 2000 = 0 ∧ abwesenheitsMinderungAbVierterTag 4 2000 = 2000 ∧
    abwesenheitsMinderungAbVierterTag 10 2000 = 14000 ∧
    -- 3 000 Euro Monatsentgelt (300 000 Cent), 30 Tage, Mangel mit 100 Promille an 10 Tagen: 100 Euro
    maengelMinderung 300000 100 10 30 = 10000 ∧
    kautionHoechst false 300000 = 300000 ∧ kautionHoechst true 300000 = 30000 ∧
    kautionZulaessig false 300000 300000 = true ∧ kautionZulaessig false 300000 300001 = false ∧
    kautionZulaessig true 300000 30000 = true ∧ kautionZulaessig true 300000 30001 = false ∧
    endeNachKuendigungBewohner 5 = 6 ∧
    -- Tod am 10. Tag eines 30-Tage-Zeitraums, 3 000 Euro vorausbezahlt: zwei Drittel zurück
    erstattungBeiTod 300000 30 10 = 200000 := by
  decide

/-- Ein Heimträger als Unternehmen und eine Bewohnerin als Privatperson: Verbrauchergeschäft. Ein
    öffentlich-rechtlicher Träger ist immer Unternehmer, die Bewohnerin bleibt Verbraucherin. -/
theorem heimvertrag_verbrauchergeschaeft_beispiele :
    heimvertragIstVerbrauchergeschaeft
      { dauerhafteOrganisation := true, geschaeftGehoertZumBetrieb := true } {} = true ∧
    heimvertragIstVerbrauchergeschaeft { oeffentlichRechtlich := true } {} = true ∧
    heimvertragIstVerbrauchergeschaeft {} {} = false := by
  decide

/-! ## Offene Zumutbarkeit: entschiedene Wertungen, Monotonie, Exaktheit (AP 209c) -/

/-- **Satz (alle Wertungen entschieden):** Sind alle fünf Wertungen `ja` oder `nein`, rechnet `pruefeKuendigung` als
    Bool-Prüfung: Form, dann Grund (bei Z 3 Ermahnung, alle zumutbaren Maßnahmen, eine ergriffene Maßnahme oder die Lesart
    ohne Maßnahme, keine Pflegezusage, Unzumutbarkeit; bei einem sonstigen Grund die Gleichwertigkeit), dann das Ende. -/
theorem pruefeKuendigung_entschieden (k : Kuendigung) (h : k.unzumutbar ≠ .offen) (hgl : k.gleichwertig ≠ .offen)
    (ha : k.alleZumutbarenErgriffen ≠ .offen) (ho : k.ohneMassnahmeGenuegt ≠ .offen) (hp : k.ohnePflegezusage ≠ .offen) :
    pruefeKuendigung k =
      if !k.schriftlich || !k.gruendeAngegeben then .formMangel
      else if !(match k.grund with
          | .betriebEingestellt => true
          | .gesundheit => true
          | .stoerung =>
              (match k.ermahnung with | some e => e.ordnungsgemaess | none => false) &&
                decide (k.alleZumutbarenErgriffen = .ja) &&
                (k.abhilfeErgriffen || decide (k.ohneMassnahmeGenuegt = .ja)) &&
                decide (k.ohnePflegezusage = .ja) && decide (k.unzumutbar = .ja)
          | .zahlungsverzug =>
              (match k.ermahnung with | some e => e.ordnungsgemaess | none => false) && decide (2 ≤ k.verzugMonate)
          | .sonstiger => decide (k.gleichwertig = .ja)
          | .keiner => false) then .keinWichtigerGrund
      else .zulaessigZumEnde (k.kuendigungsMonat + frist k.grund) := by
  unfold pruefeKuendigung grundLiegtVorW
  by_cases hf : (!k.schriftlich || !k.gruendeAngegeben) = true
  · simp [hf]
  · simp only [hf, Bool.false_eq_true, ↓reduceIte]
    cases hg : k.grund <;> simp only []
    · simp
    · simp
    · generalize (match k.ermahnung with | some e => e.ordnungsgemaess | none => false) = q
      cases q <;> cases k.abhilfeErgriffen <;> cases hu : k.unzumutbar <;> cases hz : k.alleZumutbarenErgriffen <;>
        cases hm : k.ohneMassnahmeGenuegt <;> cases hn : k.ohnePflegezusage <;>
        first
        | exact absurd hu h
        | exact absurd hz ha
        | exact absurd hm ho
        | exact absurd hn hp
        | simp [Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.oder]
    · generalize (match k.ermahnung with | some e => e.ordnungsgemaess | none => false) = q
      cases q <;> cases hv : decide (2 ≤ k.verzugMonate) <;> simp [Grundlagen.Wertung.Wertung.ofBool]
    · cases hgw : k.gleichwertig <;> first | exact absurd hgw hgl | simp
    · simp

/-- Die Kündigung als Eingabe: `k'` verfeinert `k`, wenn es sich nur in den fünf Wertungen (`unzumutbar`, `gleichwertig`,
    `alleZumutbarenErgriffen`, `ohneMassnahmeGenuegt`, `ohnePflegezusage`) unterscheidet und diese verfeinert; entschieden
    heißt: keine ist `offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Kuendigung :=
  ⟨fun k k' => ∃ u g a o p,
      k' = { k with unzumutbar := u, gleichwertig := g, alleZumutbarenErgriffen := a, ohneMassnahmeGenuegt := o,
                    ohnePflegezusage := p } ∧
      Grundlagen.Wertung.Wertung.Verfeinert k.unzumutbar u ∧ Grundlagen.Wertung.Wertung.Verfeinert k.gleichwertig g ∧
      Grundlagen.Wertung.Wertung.Verfeinert k.alleZumutbarenErgriffen a ∧
      Grundlagen.Wertung.Wertung.Verfeinert k.ohneMassnahmeGenuegt o ∧
      Grundlagen.Wertung.Wertung.Verfeinert k.ohnePflegezusage p,
   fun k => k.unzumutbar ≠ .offen ∧ k.gleichwertig ≠ .offen ∧ k.alleZumutbarenErgriffen ≠ .offen ∧
     k.ohneMassnahmeGenuegt ≠ .offen ∧ k.ohnePflegezusage ≠ .offen⟩

/-- Das Ergebnis als flacher Ergebnistyp mit dem Offen-Ausgang `Ergebnis.wichtigerGrundOffen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Ergebnis :=
  Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Ergebnis.wichtigerGrundOffen

/-- **Satz (Monotonie, `grundLiegtVorW`):** Entscheidet man Wertungen, verfeinert sich die Wertung des Grundes. -/
theorem grundLiegtVorW_mono (k : Kuendigung) (u g a o p : Grundlagen.Wertung.Wertung)
    (hu : Grundlagen.Wertung.Wertung.Verfeinert k.unzumutbar u) (hg : Grundlagen.Wertung.Wertung.Verfeinert k.gleichwertig g)
    (ha : Grundlagen.Wertung.Wertung.Verfeinert k.alleZumutbarenErgriffen a)
    (ho : Grundlagen.Wertung.Wertung.Verfeinert k.ohneMassnahmeGenuegt o)
    (hp : Grundlagen.Wertung.Wertung.Verfeinert k.ohnePflegezusage p) :
    Grundlagen.Wertung.Wertung.Verfeinert (grundLiegtVorW k)
      (grundLiegtVorW { k with unzumutbar := u, gleichwertig := g, alleZumutbarenErgriffen := a,
                               ohneMassnahmeGenuegt := o, ohnePflegezusage := p }) := by
  unfold grundLiegtVorW
  cases k.grund <;> simp only [] <;>
    first
    | exact Grundlagen.Wertung.Wertung.verfeinert_refl _
    | exact Grundlagen.Wertung.Wertung.und_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _)
        (Grundlagen.Wertung.Wertung.und_mono ha
          (Grundlagen.Wertung.Wertung.und_mono
            (Grundlagen.Wertung.Wertung.oder_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _) ho)
            (Grundlagen.Wertung.Wertung.und_mono hp hu)))
    | exact hg

/-- **Satz (Monotonie, `pruefeKuendigung`, Schnittstelle):** Entscheidet man die Wertungen, verfeinert sich das Ergebnis:
    Ein offenes Ergebnis darf sich entscheiden, ein entschiedenes bleibt gleich (`Monoton.bestimmt_bleibt`). -/
theorem pruefeKuendigung_monoton : Grundlagen.WertungSchnittstelle.Monoton pruefeKuendigung := by
  rintro k _ ⟨u, g, a, o, p, rfl, hu, hg, ha, ho, hp⟩
  show pruefeKuendigung k = .wichtigerGrundOffen ∨
    pruefeKuendigung k = pruefeKuendigung { k with unzumutbar := u, gleichwertig := g, alleZumutbarenErgriffen := a,
                                                   ohneMassnahmeGenuegt := o, ohnePflegezusage := p }
  have hm := grundLiegtVorW_mono k u g a o p hu hg ha ho hp
  unfold pruefeKuendigung
  by_cases hf : (!k.schriftlich || !k.gruendeAngegeben) = true
  · right; simp [hf]
  · simp only [hf, Bool.false_eq_true, ↓reduceIte]
    cases hgv : grundLiegtVorW k with
    | offen => left; simp
    | ja =>
      have hg' : grundLiegtVorW { k with unzumutbar := u, gleichwertig := g, alleZumutbarenErgriffen := a,
                                         ohneMassnahmeGenuegt := o, ohnePflegezusage := p } = .ja :=
        (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [hgv] using hm) (by decide)).symm
      right; simp [hg']
    | nein =>
      have hg' : grundLiegtVorW { k with unzumutbar := u, gleichwertig := g, alleZumutbarenErgriffen := a,
                                         ohneMassnahmeGenuegt := o, ohnePflegezusage := p } = .nein :=
        (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [hgv] using hm) (by decide)).symm
      right; simp [hg']

/-- Entscheidet die offenen Wertungen in Richtung `pos` (`entscheideWertung`). -/
def Kuendigung.entscheide (pos : Bool) (k : Kuendigung) : Kuendigung :=
  { k with
    unzumutbar := Grundlagen.WertungSchnittstelle.entscheideWertung k.unzumutbar (Grundlagen.Wertung.Wertung.ofBool pos)
    gleichwertig := Grundlagen.WertungSchnittstelle.entscheideWertung k.gleichwertig (Grundlagen.Wertung.Wertung.ofBool pos)
    alleZumutbarenErgriffen :=
      Grundlagen.WertungSchnittstelle.entscheideWertung k.alleZumutbarenErgriffen (Grundlagen.Wertung.Wertung.ofBool pos)
    ohneMassnahmeGenuegt :=
      Grundlagen.WertungSchnittstelle.entscheideWertung k.ohneMassnahmeGenuegt (Grundlagen.Wertung.Wertung.ofBool pos)
    ohnePflegezusage :=
      Grundlagen.WertungSchnittstelle.entscheideWertung k.ohnePflegezusage (Grundlagen.Wertung.Wertung.ofBool pos) }

/-- `Kuendigung.entscheide` verfeinert die Kündigung. -/
theorem Kuendigung.entscheide_verfeinert (pos : Bool) (k : Kuendigung) :
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert k (k.entscheide pos) :=
  ⟨_, _, _, _, _, rfl, Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
    Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
    Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
    Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
    Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _⟩

/-- **Satz (read-once):** Das Entscheiden der Wertungen in Richtung `pos` entscheidet `grundLiegtVorW` in Richtung `pos`
    (`entscheideWertung`): Jede der fünf Wertungen kommt in `grundLiegtVorW` höchstens einmal vor. -/
theorem grundLiegtVorW_entscheide (pos : Bool) (k : Kuendigung) :
    grundLiegtVorW (k.entscheide pos) =
      Grundlagen.WertungSchnittstelle.entscheideWertung (grundLiegtVorW k) (Grundlagen.Wertung.Wertung.ofBool pos) := by
  unfold grundLiegtVorW Kuendigung.entscheide
  cases k.grund <;> simp only [] <;>
    first
    | rfl
    | exact (Grundlagen.WertungSchnittstelle.entscheideWertung_ofBool _ _).symm
    | (simp only [Grundlagen.WertungSchnittstelle.entscheideWertung_und,
        Grundlagen.WertungSchnittstelle.entscheideWertung_oder,
        Grundlagen.WertungSchnittstelle.entscheideWertung_ofBool])
    | (cases pos <;> rfl)

/-- **Satz (Exaktheit, `grundLiegtVorW`, AP 209c Gruppe 7):** Ist der Grund offen, gibt es zwei Verfeinerungen der Wertungen, die
    ihn zu `ja` und zu `nein` entscheiden. -/
theorem grundLiegtVorW_exakt : Grundlagen.WertungSchnittstelle.Exakt grundLiegtVorW :=
  Grundlagen.WertungSchnittstelle.Exakt.entscheide Kuendigung.entscheide Kuendigung.entscheide_verfeinert
    grundLiegtVorW_entscheide

/-- **Satz (Exaktheit, `pruefeKuendigung`, Schnittstelle):** Ist der Ausgang `wichtigerGrundOffen`, gibt es zwei Verfeinerungen
    der Wertungen mit entschiedenen, verschiedenen Ergebnissen: `ja` ergibt `zulaessigZumEnde`, `nein`
    `keinWichtigerGrund`. Die Wertungen kommen im Ausdruck je höchstens einmal vor (read-once). -/
theorem pruefeKuendigung_exakt : Grundlagen.WertungSchnittstelle.Exakt pruefeKuendigung := by
  intro k ho
  have ho' : pruefeKuendigung k = .wichtigerGrundOffen := Decidable.of_not_not ho
  unfold pruefeKuendigung at ho'
  by_cases hf : (!k.schriftlich || !k.gruendeAngegeben) = true
  · simp [hf] at ho'
  simp only [hf, Bool.false_eq_true, ↓reduceIte] at ho'
  have hg : grundLiegtVorW k = .offen := by
    cases hgw : grundLiegtVorW k <;> simp [hgw] at ho'
    rfl
  have hform : (!k.schriftlich || !k.gruendeAngegeben) = false := by simpa using hf
  have e1 : grundLiegtVorW (k.entscheide true) = .ja := by
    rw [grundLiegtVorW_entscheide, hg]; rfl
  have e2 : grundLiegtVorW (k.entscheide false) = .nein := by
    rw [grundLiegtVorW_entscheide, hg]; rfl
  have fe : ∀ pos, (k.entscheide pos).schriftlich = k.schriftlich ∧
      (k.entscheide pos).gruendeAngegeben = k.gruendeAngegeben ∧ (k.entscheide pos).grund = k.grund ∧
      (k.entscheide pos).kuendigungsMonat = k.kuendigungsMonat := fun _ => ⟨rfl, rfl, rfl, rfl⟩
  have p1 : pruefeKuendigung (k.entscheide true) = .zulaessigZumEnde (k.kuendigungsMonat + frist k.grund) := by
    obtain ⟨a, b, c, d⟩ := fe true
    unfold pruefeKuendigung
    simp [a, b, c, d, hform, e1]
  have p2 : pruefeKuendigung (k.entscheide false) = .keinWichtigerGrund := by
    obtain ⟨a, b, c, d⟩ := fe false
    unfold pruefeKuendigung
    simp [a, b, hform, e2]
  refine ⟨k.entscheide true, k.entscheide false, Kuendigung.entscheide_verfeinert _ _,
    Kuendigung.entscheide_verfeinert _ _, ?_, ?_, ?_⟩
  · show pruefeKuendigung (k.entscheide true) ≠ .wichtigerGrundOffen
    rw [p1]; simp
  · show pruefeKuendigung (k.entscheide false) ≠ .wichtigerGrundOffen
    rw [p2]; simp
  · show ¬ (pruefeKuendigung (k.entscheide true) = .wichtigerGrundOffen ∨
      pruefeKuendigung (k.entscheide true) = pruefeKuendigung (k.entscheide false))
    rw [p1, p2]; simp

/-- **Satz (Monotonie und Exaktheit, `pruefeKuendigung`, Schnittstelle):** `pruefeKuendigung_monoton` und
    `pruefeKuendigung_exakt`; damit ist der Ausgang offen genau dann, wenn zwei Verfeinerungen der Zumutbarkeit verschieden
    ausgehen (`Grundlagen.WertungSchnittstelle.offen_gdw`). Seit Gruppe 7 gehört die Gleichwertigkeit des sonstigen Grundes
    (`gleichwertig`) dazu. -/
theorem pruefeKuendigung_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton pruefeKuendigung ∧ Grundlagen.WertungSchnittstelle.Exakt pruefeKuendigung :=
  ⟨pruefeKuendigung_monoton, pruefeKuendigung_exakt⟩

/-- **Satz (Vollständigkeit, `pruefeKuendigung`, Schnittstelle):** Sind die Zumutbarkeit und die Gleichwertigkeit entschieden
    (`Verfeinerbar.Entschieden` der Kündigung), ist der Ausgang nie `wichtigerGrundOffen`. -/
theorem pruefeKuendigung_vollstaendig : Grundlagen.WertungSchnittstelle.Vollstaendig pruefeKuendigung := by
  intro k hk
  obtain ⟨hu, hg, ha, ho, hp⟩ := hk
  show pruefeKuendigung k ≠ .wichtigerGrundOffen
  have hne : grundLiegtVorW k ≠ .offen := by
    unfold grundLiegtVorW
    cases hgr : k.grund <;> simp only []
    · decide
    · decide
    · generalize (match k.ermahnung with | some e => e.ordnungsgemaess | none => false) = q
      cases q <;> cases k.abhilfeErgriffen <;> cases hz : k.unzumutbar <;> cases hy : k.alleZumutbarenErgriffen <;>
        cases hm : k.ohneMassnahmeGenuegt <;> cases hn : k.ohnePflegezusage <;>
        simp_all [Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.oder, Grundlagen.Wertung.Wertung.ofBool]
    · generalize ((match k.ermahnung with | some e => e.ordnungsgemaess | none => false) && decide (2 ≤ k.verzugMonate)) = b
      cases b <;> simp [Grundlagen.Wertung.Wertung.ofBool]
    · exact hg
    · decide
  unfold pruefeKuendigung
  by_cases hf : (!k.schriftlich || !k.gruendeAngegeben) = true
  · simp [hf]
  · simp only [hf, Bool.false_eq_true, ↓reduceIte]
    cases h : grundLiegtVorW k <;> simp_all

/-- Nicht-Leerheit von `Verfeinerbar.Entschieden` für `Kuendigung` (`pruefeKuendigung_vollstaendig`). -/
example :
    let k : Kuendigung := { grund := .stoerung, kuendigungsMonat := 1, abhilfeErgriffen := true,
                            unzumutbar := .ja, gleichwertig := .ja, alleZumutbarenErgriffen := .ja,
                            ohneMassnahmeGenuegt := .ja, ohnePflegezusage := .ja }
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden k ∧
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden (pruefeKuendigung k) := by
  have h : Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden
      ({ grund := .stoerung, kuendigungsMonat := 1, abhilfeErgriffen := true,
         unzumutbar := .ja, gleichwertig := .ja, alleZumutbarenErgriffen := .ja,
         ohneMassnahmeGenuegt := .ja, ohnePflegezusage := .ja } : Kuendigung) :=
    ⟨by decide, by decide, by decide, by decide, by decide⟩
  exact ⟨h, pruefeKuendigung_vollstaendig _ h⟩

/-- **Beispiel (offene Zumutbarkeit, AP 209c):** Bei einer Störung mit ordnungsgemäßer Ermahnung, ergriffener Maßnahme,
    allen zumutbaren Maßnahmen und ohne Pflegezusage (beides `ja`, Annahmen dieses Beispiels) ist der Ausgang
    `wichtigerGrundOffen`, solange `unzumutbar` offen ist; mit `ja` ist die Kündigung zulässig, mit `nein` nicht. Ohne
    Ermahnung ist es `keinWichtigerGrund`, bei fehlender Form `formMangel`. `grundFeststehend` ist nur mit `ja` wahr. -/
theorem zumutbarkeit_offen_beispiele :
    let stoerung : Kuendigung :=
      { grund := .stoerung, ermahnung := some ermahnungOk, abhilfeErgriffen := true, alleZumutbarenErgriffen := .ja,
        ohnePflegezusage := .ja, kuendigungsMonat := 5 }
    stoerung.unzumutbar = .offen ∧
    pruefeKuendigung stoerung = .wichtigerGrundOffen ∧
    pruefeKuendigung { stoerung with unzumutbar := .ja } = .zulaessigZumEnde 6 ∧
    pruefeKuendigung { stoerung with unzumutbar := .nein } = .keinWichtigerGrund ∧
    pruefeKuendigung { stoerung with ermahnung := none } = .keinWichtigerGrund ∧
    pruefeKuendigung { stoerung with schriftlich := false } = .formMangel ∧
    grundFeststehend stoerung = false ∧ grundFeststehend { stoerung with unzumutbar := .ja } = true ∧
    grundFeststehend { stoerung with unzumutbar := .nein } = false := by
  decide

/-- **Satz (eine ergriffene Maßnahme genügt nicht):** Ist bei einer Störung eine zumutbare Maßnahme unterblieben
    (`alleZumutbarenErgriffen = nein`), liegt der Grund nicht vor, was immer sonst feststeht oder offen ist, auch wenn
    andere Maßnahmen ergriffen wurden (OGH 7 Ob 102/16z, Punkt C.II.6; ErläutRV 202 BlgNR XXII. GP, zu § 27i). -/
theorem unterlassene_massnahme_kein_grund (k : Kuendigung) (hg : k.grund = .stoerung)
    (ha : k.alleZumutbarenErgriffen = .nein) : grundLiegtVorW k = .nein := by
  unfold grundLiegtVorW
  rw [hg]
  simp only [ha]
  cases (Grundlagen.Wertung.Wertung.ofBool
    (match k.ermahnung with | some e => e.ordnungsgemaess | none => false)) <;> rfl

/-- **Beispiel:** Ermahnt, eine Maßnahme ergriffen, Fortsetzung unzumutbar, aber eine zumutbare Behandlung unterblieben:
    kein wichtiger Grund. -/
example : pruefeKuendigung
    { grund := .stoerung, ermahnung := some ermahnungOk, abhilfeErgriffen := true, alleZumutbarenErgriffen := .nein,
      ohnePflegezusage := .ja, unzumutbar := .ja, kuendigungsMonat := 5 } = .keinWichtigerGrund := by decide

/-- **Satz (Lesarten ohne ergriffene Maßnahme):** War keine Maßnahme zumutbar (`alleZumutbarenErgriffen = ja` ohne
    ergriffene Maßnahme) und steht alles andere fest, hängt der Ausgang allein an `ohneMassnahmeGenuegt`: offen, nach dem Schluss aus ‚alle zumutbaren‘ zulässig, nach der Lesart des Wortlauts kein Grund. (Ausgewiesen: folgt durch Ausrechnen der Definition.) -/
theorem ohne_zumutbare_massnahme_lesarten (m : Nat) :
    let k : Kuendigung :=
      { grund := .stoerung, ermahnung := some ermahnungOk, abhilfeErgriffen := false, alleZumutbarenErgriffen := .ja,
        ohnePflegezusage := .ja, unzumutbar := .ja, kuendigungsMonat := m }
    pruefeKuendigung k = .wichtigerGrundOffen ∧
    pruefeKuendigung { k with ohneMassnahmeGenuegt := .ja } = .zulaessigZumEnde (m + 1) ∧
    pruefeKuendigung { k with ohneMassnahmeGenuegt := .nein } = .keinWichtigerGrund :=
  ⟨rfl, rfl, rfl⟩

/-- **Beispiel zu `ohne_zumutbare_massnahme_lesarten`:** Kündigung im Mai. -/
example : pruefeKuendigung
    { grund := .stoerung, ermahnung := some ermahnungOk, abhilfeErgriffen := false, alleZumutbarenErgriffen := .ja,
      ohneMassnahmeGenuegt := .ja, ohnePflegezusage := .ja, unzumutbar := .ja, kuendigungsMonat := 5 } =
    .zulaessigZumEnde 6 := by decide

/-- **Satz:** Wurde eine Maßnahme ergriffen, ist die Lesart `ohneMassnahmeGenuegt` ohne Wirkung. -/
theorem ergriffen_lesart_unerheblich (k : Kuendigung) (w : Grundlagen.Wertung.Wertung) (h : k.abhilfeErgriffen = true) :
    grundLiegtVorW { k with ohneMassnahmeGenuegt := w } = grundLiegtVorW k := by
  unfold grundLiegtVorW
  cases k.grund <;> simp only [h] <;>
    cases w <;> cases k.ohneMassnahmeGenuegt <;> rfl

/-- **Beispiel zu `ergriffen_lesart_unerheblich`:** Mit ergriffener Maßnahme ist die Kündigung auch nach der Lesart `nein`
    zulässig. -/
example : pruefeKuendigung
    { grund := .stoerung, ermahnung := some ermahnungOk, abhilfeErgriffen := true, alleZumutbarenErgriffen := .ja,
      ohneMassnahmeGenuegt := .nein, ohnePflegezusage := .ja, unzumutbar := .ja, kuendigungsMonat := 5 } =
    .zulaessigZumEnde 6 := by decide

/-- **Beispiel (Zusage besonderer Pflege, ErläutRV 202 BlgNR XXII. GP):** Offen, solange `ohnePflegezusage` offen ist; steht
    eine Zusage entgegen, ist es kein wichtiger Grund. -/
example :
    let k : Kuendigung :=
      { grund := .stoerung, ermahnung := some ermahnungOk, abhilfeErgriffen := true, alleZumutbarenErgriffen := .ja,
        unzumutbar := .ja, kuendigungsMonat := 5 }
    pruefeKuendigung k = .wichtigerGrundOffen ∧
    pruefeKuendigung { k with ohnePflegezusage := .nein } = .keinWichtigerGrund := by decide

/-- **Beispiel (offene Gleichwertigkeit, AP 209c Gruppe 7):** Bei einem sonstigen Grund ist der Ausgang `wichtigerGrundOffen`,
    solange `gleichwertig` offen ist (auch ohne Angabe: Voreinstellung `offen`); mit `ja` ist die Kündigung zulässig, mit `nein`
    nicht (RS0130860: das Gericht wertet, ob dem Grund dieselbe Bedeutung zukommt). Die Tatbestände mit feststehenden
    Tatsachen (Z 1 Betrieb eingestellt, Z 2 Gesundheit) sind von der Wertung unabhängig, fehlende Form ist `formMangel`. -/
theorem gleichwertigkeit_offen_beispiele :
    let sonst : Kuendigung := { grund := .sonstiger, abhilfeErgriffen := false, kuendigungsMonat := 5 }
    sonst.gleichwertig = .offen ∧
    pruefeKuendigung sonst = .wichtigerGrundOffen ∧
    pruefeKuendigung { sonst with gleichwertig := .ja } = .zulaessigZumEnde 6 ∧
    pruefeKuendigung { sonst with gleichwertig := .nein } = .keinWichtigerGrund ∧
    pruefeKuendigung { sonst with schriftlich := false } = .formMangel ∧
    pruefeKuendigung { sonst with grund := .betriebEingestellt } = .zulaessigZumEnde 8 ∧
    pruefeKuendigung { sonst with grund := .gesundheit } = .zulaessigZumEnde 6 ∧
    pruefeKuendigung { sonst with grund := .keiner } = .keinWichtigerGrund ∧
    grundFeststehend sonst = false ∧ grundFeststehend { sonst with gleichwertig := .ja } = true ∧
    grundFeststehend { sonst with gleichwertig := .nein } = false := by
  decide


end AustrianLawLean.KSchG.Heimvertrag
