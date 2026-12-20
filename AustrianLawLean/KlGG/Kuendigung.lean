import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kleingartengesetz: Kündigung, Zahlungsrückstand, Tod des Unterpächters und Dienstverhältnis (§§ 6, 7, 12, 15, 17)

Quelle: RIS, Kleingartengesetz (KlGG), BGBl. Nr. 6/1959, Gesetzesnummer 10011324, Fassung vom 13. Dezember 2026, CC BY 4.0.
§§ 6, 7 gelten in dieser Fassung seit 22. März 1990, § 12 seit 22. März 1990, § 15 seit 1. September 1999, § 17 seit 10. Jänner 1959.

**§ 6 Abs 1 KlGG** (NOR12146551): „Generalpachtverträge können nur zum Ende eines Kalenderjahres unter Einhaltung einer
halbjährigen Kündigungsfrist gekündigt werden. Wird das Grundstück (der Grundstücksteil) für Zwecke des
Eisenbahnbetriebes oder des Eisenbahnverkehres, der Luftfahrt oder der öffentlichen Elektrizitätsversorgung benötigt und die
Dringlichkeit dieser Zwecke von dem nach dem Zweck zuständigen Bundesminister bestätigt, tritt als Kündigungstermin an die
Stelle des Endes des Kalenderjahres das Ende jedes Kalenderviertels und an die Stelle der halbjährigen Kündigungsfrist eine
dreimonatige Kündigungsfrist.“ Abs 2 nennt die Gründe lit a bis f für Verträge auf unbestimmte Zeit, Abs 3: „Der Verpächter
kann einen auf bestimmte Zeit abgeschlossenen Generalpachtvertrag vor Ablauf der Vertragsdauer kündigen, wenn einer der im
Abs. 2 lit. b, d, e oder f angeführten Gründe vorliegt; die Bestimmungen des Abs. 1 gelten sinngemäß.“ Abs 2 lit d: „wenn der
Generalpächter trotz einer nach Eintritt der Fälligkeit mittels eingeschriebenen Briefes erfolgten Mahnung mit der Zahlung
des Pachtzinses länger als drei Monate im Rückstande bleibt“.

**§ 7 KlGG** (NOR12146552): Abs 4: „Erkennt das Gericht die Kündigung aus den Gründen des § 6 Abs. 2 lit. a, b, c oder f als
wirksam, so hat es im Urteil auszusprechen, daß das Grundstück (der Grundstücksteil) nur Zug um Zug gegen Leistung einer
ziffermäßig zu bestimmenden Entschädigung nach § 9 Abs. 1 [...] zu räumen ist.“ Abs 5 Satz 1: „Wenn der Generalpächter, dem
nur aus dem Grunde des § 6 Abs. 2 lit. d gekündigt wurde und den an dem Zahlungsrückstande kein grobes Verschulden trifft,
vor Schluß der der Entscheidung des Gerichtes erster Instanz unmittelbar vorangehenden Verhandlung den geschuldeten Betrag
entrichtet, ist die Kündigung aufzuheben [...].“

**§ 12 KlGG** (NOR12146557): Abs 1: „Unterpachtverträge können nur zum 31. März oder 30. November eines jeden Jahres unter
Einhaltung einer dreimonatigen Kündigungsfrist gekündigt werden.“ Abs 2: „Der Generalpächter kann den Unterpachtvertrag,
gleichgültig, ob er auf unbestimmte oder bestimmte Zeit abgeschlossen ist, nur aus wichtigen Gründen kündigen. Als ein
wichtiger Grund ist insbesondere anzusehen, wenn a) der Unterpächter mit der Zahlung des Unterpachtzinses, von Umlagen oder
Beiträgen [...] trotz einer nach Eintritt der Fälligkeit mittels eingeschriebenen Briefes ausgesprochenen Mahnung länger als
einen Monat im Rückstande bleibt; b) der Unterpächter durch sein rücksichtsloses, anstößiges oder sonst grob ungehöriges
Verhalten anderen Kleingärtnern das Zusammenleben verleidet; c) [...] einer strafbaren Handlung gegen das Eigentum, die
Sittlichkeit oder die körperliche Sicherheit schuldig macht [...]; d) [...] ohne zwingenden Grund länger als ein Jahr nicht im
Sinne des § 1 Abs. 1 verwendet [...]; e) [...] erwerbsmäßig nutzt oder gegen die Bestimmung des § 3 Abs. 1 oder 3 verstößt.“
Abs 4: „Als Kündigungsgrund nach Abs. 2 lit. b und c kann ein Verhalten des Unterpächters oder der im Abs. 3 genannten
Personen nicht herangezogen werden, wenn seither mehr als ein halbes Jahr verstrichen ist.“ Abs 6 Satz 1: „Wenn ein
Unterpächter, dem nur aus dem Grunde des Abs. 2 lit. a gekündigt wurde und den an dem Zahlungsrückstand kein grobes
Verschulden trifft, vor Schluß der der Entscheidung des Gerichtes erster Instanz unmittelbar vorangehenden Verhandlung den
geschuldeten Betrag entrichtet, ist die Kündigung aufzuheben.“

**§ 15 KlGG** (NOR12159417): Abs 1: „Durch den Tod des Unterpächters wird der Unterpachtvertrag aufgelöst, es sei denn, daß
binnen zwei Monaten der Ehegatte, Verwandte in gerader Linie oder Wahlkinder des Verstorbenen oder eine andere Person, die an
der Bewirtschaftung des Kleingartens in den letzten fünf Jahren maßgeblich mitgewirkt hat, schriftlich die Bereitschaft
erklären, den Unterpachtvertrag fortzusetzen. [...] Der Ehegatte und die Kinder des Verstorbenen haben den Vorzug vor anderen
Eintrittsberechtigten; unter diesen gehen diejenigen, die den Kleingarten bewirtschaftet haben, den übrigen vor. Soweit nach
diesen Vorschriften mehrere Personen für das Eintrittsrecht in Betracht kommen, entscheidet der Generalpächter unter diesen
nach seiner Wahl.“ Abs 3: „Eine Person, die selbst oder deren Ehegatte bereits einen Kleingarten im selben Bundesland innehat,
kann in den Vertrag nur eintreten, wenn sie den bisher innegehabten Kleingarten zuvor aufgegeben hat; dies gilt auch für den
Eigentümer eines Kleingartens.“

**§ 17 KlGG** (NOR12146562): „[...] Mit Beendigung des Dienstverhältnisses erlischt auch das Pachtverhältnis. Endet das
Dienstverhältnis zwischen dem 1. April und dem 30. November eines Kalenderjahres, erlischt das Pachtverhältnis erst mit dem
30. November des laufenden Kalenderjahres.“

## Rechtsprechung

Abfrage im RIS (Justiz, Norm ‚KlGG‘, ‚KlGG §12‘, ‚KlGG §6‘, ‚KlGG §15‘). Gelesen im Wortlaut:

* **RS0075143** (OGH 7 Ob 562/95, zu § 12 Abs 1 und § 18): Die Kündigungstermine »dienen dem
  Zweck, die Beendigung des Bestandverhältnisses nur zu den im Gesetz vorgesehenen Terminen zu ermöglichen, sodaß die
  Aufkündigung des Bestandverhältnissen zu anderen Terminen schlechthin ausgeschlossen ist, selbst wenn für den Aufgekündigten
  ein günstigerer Kündigungstermin gewählt wird.« Das Modell folgt dem: `unterpachtTerminGewahrt` kennt nur die zwei
  Termine, auch wenn der gewählte Termin später läge (`spaeterer_termin_hilft_nicht`).
* **RS0075141** (OGH 7 Ob 562/95): Bei der Fiktion des § 2 gelten die Kündigungsbeschränkungen nach einer Analogie zum MRG auch für die
  erforderliche gerichtliche Kündigung des Bestandgebers: »nur bei Vorliegen wichtiger Kündigungsgründe«. Die zweite Entscheidung der Kette,
  OGH 8 Ob 240/01d, ist im RIS als ‚Gegenteilig‘ vermerkt und lehnt die Analogie zum MRG ab (Spannung in `KlGG/Begriff.lean`). Nicht modelliert.
* **RS0132944** (OGH 8 Ob 87/19f, 7 Ob 104/19y, ECLI:AT:OGH0002:2019:RS0132944): »Bei Vereinigung der Stellung des Eigentümers
  und des Generalpächters ist der Kündigungsgrund des § 6 Abs 2 lit b KlGG auch als wichtiger Grund iSd § 12 Abs 2 KlGG
  anzusehen.« Nicht modelliert (Wertung von „wichtiger Grund“).
* **RS0126069** (OGH 1 Ob 87/10s, ECLI:AT:OGH0002:2010:RS0126069, zu § 15 Abs 1): »Der Begriff „Kinder der Verstorbenen“ erfasst auch
  Enkelkinder. Auch innerhalb der ersten Gruppe der potentiell Eintrittsberechtigten gehen Personen (Ehegatte, Kinder), die den
  Kleingarten in den letzten fünf Jahren maßgeblich bewirtschaftet haben, den übrigen vor.« Das geht über den Wortlaut hinaus
  (Enkelkinder; Bewirtschaftung ordnet auch die erste Gruppe); das Modell folgt dem (`Bewerber.rang`, `in_betracht_beispiele`).
* **RS0112512** (OGH 7 Ob 236/99b, 6 Ob 2/14h, ECLI:AT:OGH0002:1999:RS0112512): § 15 Abs 1 ist »eine Norm relativ zwingenden
  Charakters«; eine vertraglich längere Eintrittsfrist ist zulässig. Nicht modelliert (das Modell rechnet die zwei Monate des Gesetzes).
* **RS0063787** (OGH 4 Ob 540/92 u. a., ECLI:AT:OGH0002:1992:RS0063787): Die Bereitschaftserklärung »kann daher nicht durch eine
  telefonische oder sonstige mündliche Mitteilung an den Obmann [...] ersetzt werden«; dagegen **RS0130822** (OGH 4 Ob 105/16v,
  ECLI:AT:OGH0002:2016:RS0130822): »Die nach § 15 Abs 1 KlGG erforderliche Bereitschaft des Eintretenden bzw die Zustimmung des
  Bestandgebers können auch mündlich oder schlüssig erteilt werden.« Die Form ist nicht modelliert; die Volltexte sind nicht gelesen.
* **RS0028862** (OGH 4 Ob 18/75 u. a., ECLI:AT:OGH0002:1975:RS0028862, zu § 20 AngG und § 903 ABGB): Bei zwingenden
  Mindestkündigungsfristen ist geregelt, »daß dem Angestellten die angeführten Mindestfristen auf jeden Fall und ungekürzt gewahrt
  bleiben«. Für die Kündigungsfristen des KlGG ist das eine **Analogie** (siehe `fristGewahrt`).

## Fristen und freie Tage

Fristen, vor deren Ablauf eine Handlung vorzunehmen ist (Erklärung nach § 15 Abs 1, Zahlung vor dem Verzug nach § 6 Abs 2 lit d
und § 12 Abs 2 lit a, Kündigung vor der Verfristung nach § 12 Abs 4), rechnet das Modul mit den Bausteinen aus
`Grundlagen/Fristende.lean`: rechnerisches Ende mit `Datum.plusMonate` (Klemmregel, § 902 Abs 2 ABGB), dann die Regel als Parameter
(im Zivilrecht `Regel.zivilrecht`, Art 5 EuFrÜb: Samstag, Sonntag, Feiertag rücken auf den nächsten Werktag; offen nur am Karfreitag).
Die Kündigungsfristen des § 6 Abs 1 und § 12 Abs 1 sind dagegen vom Termin **zurückgerechnet**: Art 5 EuFrÜb gilt für sie nicht
(Art 1 Abs 1 letzter Satz EuFrÜb, RS0116194, siehe `Grundlagen.Fristende`), und der **nächste** Werktag ist hier nie eine Lesart (der Zugang
nach dem rechnerisch letzten Tag wäre verspätet). Offen ist nach 10 ObS 90/20p (Rn 17 f), ob § 903 Satz 3 ABGB spiegelbildlich gilt: Die zwei Lesarten sind der
rechnerisch letzte Zugangstag (‚keine Wirkung‘, Analogie zu RS0028862: die Frist bleibt ungekürzt) und der **vorangehende** Werktag
(`Fristfunktion.rueckwaerts`). Die Funktionen mit `Bool` (`unterpachtTerminGewahrt`, `generalpachtTerminGewahrt`) rechnen die erste Lesart;
`unterpachtTerminW` und `generalpachtTerminW` rechnen beide und geben dazwischen `offen`.

## Spannungen

### Enkelkinder gehören zu den Kindern, und Bewirtschaftung ordnet auch Ehegatten und Kinder
**Art:** Ergänzung

**Wortlaut:** § 15 Abs 1 KlGG: „Der Ehegatte und die Kinder des Verstorbenen haben den Vorzug vor anderen Eintrittsberechtigten; unter diesen
gehen diejenigen, die den Kleingarten bewirtschaftet haben, den übrigen vor.“ (NOR12159417)

**Rechtsprechung:** RS0126069 (OGH 1 Ob 87/10s, 1. 6. 2010): »Der Begriff „Kinder der Verstorbenen“ erfasst auch Enkelkinder. Auch innerhalb der
ersten Gruppe der potentiell Eintrittsberechtigten gehen Personen (Ehegatte, Kinder), die den Kleingarten in den letzten fünf Jahren maßgeblich
bewirtschaftet haben, den übrigen vor.«

**Modell:** Das Modell folgt dem Rechtssatz (`Beziehung.enkel`, `Bewerber.rangMit`); `in_betracht_beispiele` zeigt, dass ein Kind, das den Garten
bewirtschaftet hat, dem Ehegatten vorgeht, der es nicht getan hat. Dass die Bewirtschaftung auch unter den übrigen Eintrittsberechtigten ordnet,
liest das Modell aus dem ‚Auch‘ des Rechtssatzes (Lesart).

### Die Bereitschaftserklärung ist „schriftlich“, ein Rechtssatz lässt sie auch mündlich oder schlüssig zu
**Art:** Einschränkung

**Wortlaut:** § 15 Abs 1 KlGG: „schriftlich die Bereitschaft erklären, den Unterpachtvertrag fortzusetzen“ (NOR12159417)

**Rechtsprechung:** RS0063787 (OGH 4 Ob 540/92 bis 5 Ob 162/20i): »Die im Gesetz geforderte Bereitschaftserklärung kann daher nicht durch eine
telefonische oder sonstige mündliche Mitteilung an den Obmann - der sich vielleicht gerade in seiner Privatsphäre befindet - ersetzt werden.«
RS0130822 (OGH 4 Ob 105/16v, 24. 5. 2016): »Die nach § 15 Abs 1 KlGG erforderliche Bereitschaft des Eintretenden bzw die Zustimmung des
Bestandgebers können auch mündlich oder schlüssig erteilt werden.« Die Entscheidung 4 Ob 105/16v steht in beiden Ketten; die Volltexte sind
nicht gelesen.

**Modell:** Die Form der Erklärung ist nicht modelliert; `eintrittsErklaerungRechtzeitig` prüft nur den Tag.

## Befunde

* **Der letzte Tag der Kündigung ist für beide Termine gerechnet** (`unterpacht_letzter_zugang_maerz_ohne_verschiebung`,
  `unterpacht_letzter_zugang_november_ohne_verschiebung`): Für den Termin 31. März muss die Kündigung spätestens am 31. Dezember, für den
  30. November spätestens am 31. August zugehen; einen Tag später (1. Jänner, 1. September) ist der Termin verfehlt, in jedem Jahr, **wenn** ein
  letzter Zugangstag an einem Sonn- oder Feiertag nicht vorverlegt wird (Lesart ‚keine Wirkung‘, siehe oben). Ob der vorangehende Werktag gilt,
  lässt `unterpachtTerminW` offen: Für den 31. März 2029 (letzter Zugangstag Sonntag, 31. Dezember 2028) ist ein Zugang bis Samstag, 30. Dezember `ja` (der Samstag zählt rückwärts als Werktag, beide Lesarten stimmen für ihn überein),
  am Sonntag `offen`, ab dem 1. Jänner 2029 `nein`; der nächste Werktag (2. Jänner) ist keine Lesart (`unterpacht_feiertag_lesarten`). Die Frist wird mit
  `Datum.plusMonate` nach der Klemmregel gerechnet (§ 902 ABGB); das KlGG ordnet die Berechnung nicht an. Die beiden Sätze mit
  den Namen `…_ohne_verschiebung` beweisen nur die Bool-Sicht (rechnerisch letzter Tag), nicht die andere.
* **Dieselbe Lesart gilt für den Generalpachtvertrag** (§ 6 Abs 1, `generalpachtTerminW`, `generalpacht_feiertag_lesarten`): Für den Termin
  31. Dezember 2024 (halbjährige Frist) ist der letzte Zugangstag Sonntag, 30. Juni 2024; ein Zugang bis Samstag, 29. Juni ist `ja`, am Sonntag `offen`, am
  Montag, 1. Juli 2024 `nein` (`generalpachtTerminGewahrt` gibt für den Sonntag `true`, das nur die Lesart ‚keine Wirkung‘ ist). Mit bestätigter Dringlichkeit ist für den Termin
  30. Juni 2024 der letzte Zugangstag der Ostersonntag, 31. März; ein Zugang am Samstag davor ist `ja`, am Ostersonntag `offen`, am Ostermontag `nein`.
* **Ein Jahr ist eine Zahl, die das Modell rechnet** (`bebauungInnerhalbEinesJahres`, `bebauung_jahresgrenze`, `laengerAlsEinJahrNichtVerwendet`,
  `nichtverwendung_jahresgrenze`): § 6 Abs 2 lit b („innerhalb eines Jahres“) und § 12 Abs 2 lit d („länger als ein Jahr“). Die Jahresfrist
  zu lit b nennt keinen Beginn; das Modell rechnet ab Zugang der Kündigung und ab dem Kündigungstermin und gibt dazwischen `offen` (Lesart).
  Bei lit d ist es ein Zustand (kein Handeln vor Fristablauf): Am Jahrestag ist der Zeitraum noch nicht „länger als ein Jahr“, am Tag darauf schon.
* **Ein Fristende am Wochenende rückt** (`eintritt_grenzen`, `verfristung_grenze`): Stirbt der Unterpächter am 31. Dezember 2026,
  endet die Frist für die Erklärung rechnerisch am Sonntag, 28. Februar 2027, und rückt auf Montag, 1. März; stirbt er am
  15. März 2027, rückt das Ende vom Samstag, 15. Mai, über Sonntag und Pfingstmontag auf Dienstag, 18. Mai (Art 5 EuFrÜb).
* **Ein günstigerer Termin rettet die Kündigung nicht** (RS0075143, `spaeterer_termin_hilft_nicht`).
* **Zahlungsrückstand: ein Monat beim Unterpächter, drei Monate beim Generalpächter** (`rueckstand_grenzen`,
  `rueckstandsfrist_beispiele`). Beginnt die Frist mit der Mahnung (Lesart der Bool-Sicht) oder mit der Fälligkeit? Der Wortlaut sagt es
  nicht; `rueckstandUeberFristW` rechnet beide und gibt dazwischen `offen` (`rueckstand_lesarten`): Fälligkeit 1. Jänner 2027, Mahnung
  15. Jänner, beim Unterpächter ist der Rückstand am 5. Februar `offen`, am 16. Februar `ja`.
* **§ 7 Abs 5 und § 12 Abs 6 ordnen die Aufhebung an, wenn alle drei Voraussetzungen vorliegen** (`aufhebungNachAbs5Abs6`,
  `aufhebung_ja_nur_bei_allen_voraussetzungen`); fehlt eine, so ist das Ergebnis `offen`, nie `nein` (`aufhebung_nie_nein`): Die
  Bestimmungen sagen nichts darüber, ob die Kündigung aus einem anderen Grund aufzuheben oder zu verwerfen ist. Ein offenes oder bejahtes grobes Verschulden ist
  ebenfalls `offen` (`aufhebung_ausgaenge`).
* **Räumung Zug um Zug gegen Entschädigung nur bei vier der sechs Gründe** (`zugUmZug_nur_bei_a_b_c_f`, für alle sechs Gründe bewiesen): § 7 Abs 4 verlangt den Ausspruch
  „Zug um Zug“ nur bei lit a, b, c und f; bei Zahlungsverzug (lit d) und Nichtunterverpachtung (lit e) verlangt § 7 Abs 4 ihn nicht. Ob der Generalpächter sonst Aufwendungsersatz nach § 9 Abs 1 verlangen kann, entscheidet das Modell nicht.
* **Verhalten verfristet nach einem halben Jahr, aber nur bei lit b und c** (`verfristung_nur_b_und_c`).
* **Rangfolge beim Eintritt nach dem Tod** (`ehegatte_und_kinder_verdraengen_andere`): Ist ein Ehegatte oder ein Kind unter
  den Bewerbern, kommt nur ein Ehegatte, Kind oder (Lesart) Wahlkind in Betracht; der Vorrang gilt nur, wenn keine Einigung zustande kommt
  (nicht modelliert). Innerhalb jeder Gruppe geht vor, wer den Kleingarten bewirtschaftet hat, auch beim Ehegatten und den Kindern
  (RS0126069, `in_betracht_beispiele`).

## Nicht modelliert

Die Wertungen in den Kündigungsgründen (dringender Eigenbedarf, wichtiger Grund, unverhältnismäßiger Nachteil, grobes Verschulden,
angemessenes Ersatzgrundstück, zwingender Grund, geringfügige Fälle) sind Parameter des Aufrufers, wo sie vorkommen (`grobesVerschulden`,
`zwingenderGrund`); die Gründe selbst sind nur als Aufzählung modelliert (`GeneralpachtGrund`, `UnterpachtGrund`). Die Stellen im Einzelnen:

* @nicht-modelliert 10011324/p6/abs4: Nichtigkeit einer Vereinbarung, die dem Verpächter ein weiteres Kündigungsrecht gibt: eine Rechtsfolge auf Vertragsklauseln, die das Modell nicht führt.
* @nicht-modelliert 10011324/p6/abs5: Beschränkung der Kündigung auf einzelne Teile des Pachtgrundstücks; das Modell kennt das Grundstück nur als Ganzes.
* @nicht-modelliert 10011324/p6/abs6: Verlängerung auf unbestimmte Zeit bei Zutreffen der Voraussetzungen des § 569 ZPO; die Voraussetzungen stehen in der ZPO und werden hier nicht gerechnet.
* @nicht-modelliert 10011324/p7/abs1/satz1: Generalpachtverträge können nur gerichtlich gekündigt werden (auch bei Unterpachtverträgen nach § 12 Abs 5): eine Kündigung durch bloßen Brief genügt nicht; das Modell prüft nur Termin und Frist, nicht die Form.
* @nicht-modelliert 10011324/p7/abs1/satz2: die Kündigungsgründe sind kurz anzuführen, andere kann der Verpächter im Verfahren nicht mehr geltend machen: Verfahrensregel ohne Zahl, Frist oder Tatsache, die das Modell prüft.
* @nicht-modelliert 10011324/p7/abs1/satz3: Beweislast des Verpächters für den Kündigungsgrund: Verfahrensregel.
* @nicht-modelliert 10011324/p7/abs2: Pflicht des Generalpächters, die Unterpächter „unverzüglich“ zu verständigen: unbestimmte Frist ohne Zahl.
* @nicht-modelliert 10011324/p7/abs3: Wirksamerklärung nur hinsichtlich einzelner Teile des Pachtgrundstücks (siehe § 6 Abs 5).
* @nicht-modelliert 10011324/p7/abs5/satz2: Kostenersatz des zahlenden Generalpächters: Rechtsfolge der Höhe nach, die das Modell nicht rechnet.
* @nicht-modelliert 10011324/p7/abs5/satz3: Beschluss über die Höhe des geschuldeten Betrags bei Streit: Verfahrensregel.
* @nicht-modelliert 10011324/p7/abs5/satz4: Unterbrechung des Kündigungsverfahrens, wenn ein Verfahren nach § 5 Abs 3 anhängig ist: Verfahrensregel.
* @nicht-modelliert 10011324/p12/abs3: Gleichstellung des Verhaltens besuchender Personen (lit b und c) mit dem des Unterpächters, wenn er die mögliche Abhilfe unterlässt: Wertung der „möglichen Abhilfe“.
* @nicht-modelliert 10011324/p12/abs5: sinngemäße Anwendung von § 6 Abs 4 und § 7 Abs 1 und 4 auf Unterpachtverträge: Verweis auf nicht modellierte Regeln (siehe dort).
* @nicht-modelliert 10011324/p12/abs6/satz2: Kostenersatz des zahlenden Unterpächters (wie § 7 Abs 5 Satz 2).
* @nicht-modelliert 10011324/p12/abs6/satz3: Beschluss über die Höhe des geschuldeten Betrags (wie § 7 Abs 5 Satz 3).
* @nicht-modelliert 10011324/p12/abs6/satz4: Unterbrechung des Kündigungsverfahrens bei anhängigem Verfahren nach § 11 Abs 4: Verfahrensregel.
* @nicht-modelliert 10011324/p15/abs1/satz2: Anerkennung des Eintritts durch den Generalpächter „längstens binnen einem weiteren Monat“: Der Beginn der Frist ist nach dem Wortlaut nicht eindeutig.
* @nicht-modelliert 10011324/p15/abs1a: Ehegatten oder Lebensgefährten als gemeinsame Unterpächter: Der Überlebende setzt den Vertrag allein fort; das Modell kennt nur einen einzelnen Unterpächter.
* @nicht-modelliert 10011324/p15/abs2: Wert der Aufwendungen, für die im Todeszeitpunkt ein Entschädigungsanspruch bestünde: Rechtsfolge der Höhe nach.
* @nicht-modelliert 10011324/p17/t1/satz1: Unternehmer als Verpächter an Betriebsangehörige: welche Bestimmungen für den Pachtvertrag gelten („sinngemäß“), ist nicht im Einzelnen modelliert; Beginn und Ende des Dienstverhältnisses ist Eingabe.
* @nicht-modelliert 10011324/p17/t1/satz4: Bei Beendigung des Pachtverhältnisses ist § 16 (Entschädigung) anzuwenden: Verweis auf die Höhe der Entschädigung, nicht modelliert.
* @nicht-modelliert 10011324/p15/abs4: Eintrittsrecht bei Eisenbahngrundstücken, beschränkt auf Bedienstete oder Versorgungsgenussbezieher des Eisenbahnunternehmens: Das Modell führt kein Eisenbahnunternehmen.

Weiter nicht modelliert, ohne eigene Stelle: die Kündigung durch den Unterpächter selbst, Kündigungsgründe des Einzelpächters (§ 18), die Höhe
der Entschädigung (§ 9). Zu den Voraussetzungen der Mahnung („nach Eintritt der Fälligkeit“, „mittels eingeschriebenen Briefes“) ist nur der
Beginn der Frist gerechnet (Lesarten ab Mahnung oder ab Fälligkeit: `rueckstandUeberFristW`), nicht, ob der Brief zugegangen oder nur abgesendet ist. In § 15
ist die Eigenschaft als „Kinder“ bei Wahlkindern als Lesart ausgewiesen (Parameter `wahlkindAlsKind` von `Bewerber.rangMit`; der Wortlaut nennt Wahlkinder in Satz 1
gesondert, beim Vorzug in Satz 3 nur „die Kinder“; unter den sieben Rechtssätzen zu § 15 KlGG keiner dazu; der Unterschied in `wahlkind_lesarten`).
Ebenso nicht modelliert: die Einigung der Bewerber (Satz 3: der Vorrang gilt nur, „falls [...] eine Einigung [...] nicht zustande gekommen ist“), die Form der
Erklärung („schriftlich“; RS0063787 und RS0130822, siehe oben) und eine vertraglich längere Eintrittsfrist (RS0112512).
Wertungen des Aufrufers sind: die „Möglichkeit der fristgerechten Durchführung … glaubhaft gemacht“ (§ 6 Abs 2 lit b), der Beitrag zur Verlegung (lit c),
die schriftlich gesetzte angemessene Frist (lit e; ebenso § 12 Abs 2 lit d zweiter Fall mit den Bewirtschaftungsmängeln trotz Mahnung); § 17: Unternehmer als Verpächter an Betriebsangehörige im Einzelnen; Beginn und Ende des Dienstverhältnisses ist Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 7, 12, 15, 17 KlGG, OGH RS0075143, RS0126069, RS0132944 | `unterpacht_letzter_zugang_maerz_ohne_verschiebung`, `generalpacht_feiertag_lesarten`, `eintritt_grenzen`, `zugUmZug_nur_bei_a_b_c_f`, `aufhebung_nie_nein`

namespace AustrianLawLean.KlGG.Kuendigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Kündigungstermine und Fristen -/

/-- Die Kündigungsfrist von `monate` Monaten ist gewahrt, wenn sie bei Zugang am Tag `zugang` spätestens am `termin` abläuft.
    **Lesart:** Die Frist wird mit `Datum.plusMonate` (Klemmregel, § 902 ABGB) gerechnet; das KlGG ordnet keine Berechnung an.
    Die Frist ist vom Termin zurückgerechnet: Art 5 EuFrÜb gilt nicht (Art 1 Abs 1 letzter Satz, RS0116194), und ein letzter
    Zugangstag an einem Sonn- oder Feiertag wird nicht vorverlegt (Lesart ‚keine Wirkung‘, Analogie zu RS0028862: die Frist
    bleibt ungekürzt; siehe Dateikopf, ‚Fristen und freie Tage‘; mit der Lesart ‚vorangehender Werktag‘: `fristGewahrtW`). -/
def fristGewahrt (zugang termin : Datum) (monate : Nat) : Bool :=
  Datum.le (Datum.plusMonate zugang monate) termin

/-- § 12 Abs 1: Termin ist der 31. März oder der 30. November.
    @key 10011324/p12/abs1 -/
def istUnterpachtTermin (d : Datum) : Bool :=
  (d.monat == 3 && d.tag == 31) || (d.monat == 11 && d.tag == 30)

/-- § 12 Abs 1: Termin und Frist einer Kündigung eines Unterpachtvertrags zum Termin `termin`, zugegangen am Tag `zugang`, sind
    gewahrt: nur zum 31. März oder 30. November, mit dreimonatiger Frist (Lesart zur Berechnung: siehe `fristGewahrt`). Grund
    (§ 12 Abs 2) und gerichtliche Form (§ 12 Abs 5) prüft die Funktion nicht. Die Bool-Sicht rechnet **ohne** Verschiebung
    (Lesart ‚keine Wirkung‘); beide Lesarten: `unterpachtTerminW`. -/
def unterpachtTerminGewahrt (zugang termin : Datum) : Bool :=
  istUnterpachtTermin termin && fristGewahrt zugang termin 3

/-- § 6 Abs 1: Der Termin ist ein zulässiger Kündigungstermin eines Generalpachtvertrags. Regelfall: nur das Ende des Kalenderjahres (31. Dezember).
    Mit bestätigter Dringlichkeit eines der genannten Zwecke (Eisenbahn, Luftfahrt, öffentliche Elektrizitätsversorgung): das Ende jedes
    Kalenderviertels (31. März, 30. Juni, 30. September, 31. Dezember). -/
def istGeneralpachtTermin (dringlichkeitBestaetigt : Bool) (termin : Datum) : Bool :=
  if dringlichkeitBestaetigt then
    (termin.monat == 3 && termin.tag == 31) || (termin.monat == 6 && termin.tag == 30) ||
      (termin.monat == 9 && termin.tag == 30) || (termin.monat == 12 && termin.tag == 31)
  else
    termin.monat == 12 && termin.tag == 31

/-- § 6 Abs 1: Termin und Frist der Kündigung eines Generalpachtvertrags sind gewahrt (Grund und gerichtliche Form prüft die
    Funktion nicht), **ohne Vorverlegung** eines letzten Zugangstags an einem Sonn- oder Feiertag (Bool-Sicht, eine der beiden Lesarten
    zum Ende einer Rückwärtsfrist; beide Lesarten: `generalpachtTerminW`). Regelfall: nur zum Ende des Kalenderjahres, halbjährige Frist. Mit
    bestätigter Dringlichkeit: zum Ende jedes Kalenderviertels, dreimonatige Frist. `dringlichkeitBestaetigt` ist
    eine Tatsachenangabe (Zweck benötigt und Dringlichkeit vom zuständigen Bundesminister bestätigt).
    @key 10011324/p6/abs1/satz1, 10011324/p6/abs1/satz2 -/
def generalpachtTerminGewahrt (dringlichkeitBestaetigt : Bool) (zugang termin : Datum) : Bool :=
  istGeneralpachtTermin dringlichkeitBestaetigt termin &&
    fristGewahrt zugang termin (if dringlichkeitBestaetigt then 3 else 6)

/-- **§ 12 Abs 1, für jedes Jahr j, in der Lesart ‚keine Wirkung‘ (Bool-Sicht):** Für den Termin 31. März des Folgejahres genügt
    der Zugang am 31. Dezember, nicht mehr der Zugang am 1. Jänner. Die andere Lesart (ein letzter Zugangstag an einem Sonn- oder
    Feiertag wird auf den vorangehenden Werktag vorverlegt) gibt am Sonntag `offen`, wenn der 31. Dezember ein Sonntag ist (der Samstag davor ist `ja`): `unterpachtTerminW`,
    `unterpacht_feiertag_lesarten`. -/
theorem unterpacht_letzter_zugang_maerz_ohne_verschiebung (j : Nat) :
    unterpachtTerminGewahrt ⟨j, 12, 31⟩ ⟨j + 1, 3, 31⟩ = true ∧
    unterpachtTerminGewahrt ⟨j + 1, 1, 1⟩ ⟨j + 1, 3, 31⟩ = false := by
  constructor <;>
    simp [unterpachtTerminGewahrt, istUnterpachtTermin, fristGewahrt, Datum.plusMonate, Datum.le,
      Datum.tageImMonat]

/-- **§ 12 Abs 1, für jedes Jahr j, in der Lesart ohne Verschiebung (Bool-Sicht):** Für den Termin 30. November genügt der Zugang am
    31. August (der 30. November als Fristende nach der Klemmregel), nicht mehr der Zugang am 1. September; die andere Lesart:
    `unterpachtTerminW`. -/
theorem unterpacht_letzter_zugang_november_ohne_verschiebung (j : Nat) :
    unterpachtTerminGewahrt ⟨j, 8, 31⟩ ⟨j, 11, 30⟩ = true ∧
    unterpachtTerminGewahrt ⟨j, 9, 1⟩ ⟨j, 11, 30⟩ = false := by
  constructor <;>
    simp [unterpachtTerminGewahrt, istUnterpachtTermin, fristGewahrt, Datum.plusMonate, Datum.le,
      Datum.tageImMonat]

/-- **RS0075143:** Ein anderer Termin als 31. März oder 30. November ist ausgeschlossen, auch ein späterer, den der
    Aufgekündigte günstiger fände: Zugang am 1. Jänner 2027 mit Termin 30. April 2027 (statt 31. März) ist unzulässig, der
    nächste echte Termin (30. November 2027) zulässig. -/
theorem spaeterer_termin_hilft_nicht :
    unterpachtTerminGewahrt ⟨2027, 1, 1⟩ ⟨2027, 3, 31⟩ = false ∧
    unterpachtTerminGewahrt ⟨2027, 1, 1⟩ ⟨2027, 4, 30⟩ = false ∧
    unterpachtTerminGewahrt ⟨2027, 1, 1⟩ ⟨2027, 11, 30⟩ = true := by
  decide

/-- **§ 6 Abs 1, beide Seiten der Grenzen (ohne Verschiebung):** Regelfall: Zugang am 30. Juni zum 31. Dezember ist rechtzeitig, am 1. Juli nicht;
    zum 30. Juni ist kein Termin. Mit bestätigter Dringlichkeit: Zugang am 31. Dezember zum 31. März des Folgejahres
    rechtzeitig, am 1. Jänner nicht; zum 30. Juni als Termin zulässig, ebenso zum 30. September (Zugang am 30. Juni rechtzeitig, am
    1. Juli nicht). Andere Tage sind nie Termine: der 31. Mai, der 30. März, der 30. November und der 30. Dezember (auch bei früher Kündigung),
    der 30. September ohne Dringlichkeit. -/
theorem generalpacht_grenzen :
    generalpachtTerminGewahrt false ⟨2027, 6, 30⟩ ⟨2027, 12, 31⟩ = true ∧
    generalpachtTerminGewahrt false ⟨2027, 7, 1⟩ ⟨2027, 12, 31⟩ = false ∧
    generalpachtTerminGewahrt false ⟨2026, 12, 31⟩ ⟨2027, 6, 30⟩ = false ∧
    generalpachtTerminGewahrt true ⟨2026, 12, 31⟩ ⟨2027, 3, 31⟩ = true ∧
    generalpachtTerminGewahrt true ⟨2027, 1, 1⟩ ⟨2027, 3, 31⟩ = false ∧
    generalpachtTerminGewahrt true ⟨2026, 12, 31⟩ ⟨2027, 6, 30⟩ = true ∧
    generalpachtTerminGewahrt true ⟨2027, 3, 31⟩ ⟨2027, 6, 30⟩ = true ∧
    generalpachtTerminGewahrt true ⟨2027, 4, 1⟩ ⟨2027, 6, 30⟩ = false ∧
    generalpachtTerminGewahrt true ⟨2027, 6, 30⟩ ⟨2027, 9, 30⟩ = true ∧
    generalpachtTerminGewahrt true ⟨2027, 9, 30⟩ ⟨2027, 12, 31⟩ = true ∧
    generalpachtTerminGewahrt true ⟨2027, 10, 1⟩ ⟨2027, 12, 31⟩ = false ∧
    generalpachtTerminGewahrt true ⟨2026, 1, 1⟩ ⟨2027, 12, 30⟩ = false ∧
    generalpachtTerminGewahrt true ⟨2027, 7, 1⟩ ⟨2027, 9, 30⟩ = false ∧
    generalpachtTerminGewahrt true ⟨2026, 1, 1⟩ ⟨2027, 5, 31⟩ = false ∧
    generalpachtTerminGewahrt true ⟨2026, 1, 1⟩ ⟨2027, 3, 30⟩ = false ∧
    generalpachtTerminGewahrt true ⟨2026, 1, 1⟩ ⟨2027, 11, 30⟩ = false ∧
    generalpachtTerminGewahrt false ⟨2026, 1, 1⟩ ⟨2027, 9, 30⟩ = false ∧
    generalpachtTerminGewahrt false ⟨2026, 1, 1⟩ ⟨2027, 12, 30⟩ = false := by
  decide

/-- **Kein anderer Tag als 31. März und 30. November ist ein Unterpacht-Termin** (RS0075143; Lesart ohne Verschiebung): der 31. Mai, der
    30. März, der 31. Dezember und der 29. November sind es nicht, auch bei früher Kündigung. -/
theorem unterpacht_nicht_termine :
    unterpachtTerminGewahrt ⟨2026, 1, 1⟩ ⟨2027, 5, 31⟩ = false ∧
    unterpachtTerminGewahrt ⟨2026, 1, 1⟩ ⟨2027, 3, 30⟩ = false ∧
    unterpachtTerminGewahrt ⟨2026, 1, 1⟩ ⟨2027, 12, 31⟩ = false ∧
    unterpachtTerminGewahrt ⟨2026, 1, 1⟩ ⟨2027, 11, 29⟩ = false ∧
    unterpachtTerminGewahrt ⟨2026, 1, 1⟩ ⟨2027, 3, 31⟩ = true ∧
    unterpachtTerminGewahrt ⟨2026, 1, 1⟩ ⟨2027, 11, 30⟩ = true := by
  decide

/-- Der erste 31. März oder 30. November, an dem die dreimonatige Frist (Lesart wie `fristGewahrt`) bei Zugang am Tag
    `zugang` abgelaufen ist (§ 12 Abs 1). Definition; bewiesen ist nur die Zulässigkeit (`termin_nach_frist_zulaessig`), nicht,
    dass kein früherer Termin zulässig wäre. -/
def terminNachFrist (zugang : Datum) : Datum :=
  let e := Datum.plusMonate zugang 3
  if Datum.le e ⟨e.jahr, 3, 31⟩ then ⟨e.jahr, 3, 31⟩
  else if Datum.le e ⟨e.jahr, 11, 30⟩ then ⟨e.jahr, 11, 30⟩
  else ⟨e.jahr + 1, 3, 31⟩

/-- Dieser Termin ist ein zulässiger Unterpacht-Termin (§ 12 Abs 1). -/
theorem termin_nach_frist_zulaessig (zugang : Datum) :
    unterpachtTerminGewahrt zugang (terminNachFrist zugang) = true := by
  unfold terminNachFrist unterpachtTerminGewahrt istUnterpachtTermin fristGewahrt
  generalize Datum.plusMonate zugang 3 = e
  by_cases h1 : Datum.le e ⟨e.jahr, 3, 31⟩ = true
  · simp [h1]
  · by_cases h2 : Datum.le e ⟨e.jahr, 11, 30⟩ = true
    · simp [h1, h2]
    · have h1' : Datum.le e ⟨e.jahr, 3, 31⟩ = false := by simpa using h1
      have h2' : Datum.le e ⟨e.jahr, 11, 30⟩ = false := by simpa using h2
      simp only [h1', h2', Bool.false_eq_true, ↓reduceIte]
      simp [Datum.le]

/-- Beispiele: Zugang am 15. Jänner 2027 → Termin 30. November 2027; am 31. Dezember 2026 → 31. März 2027; am
    1. Jänner 2027 → 30. November 2027 (der 1. April liegt nach dem 31. März); am 1. September 2027 → 31. März 2028. -/
theorem termin_nach_frist_beispiele :
    terminNachFrist ⟨2027, 1, 15⟩ = ⟨2027, 11, 30⟩ ∧
    terminNachFrist ⟨2026, 12, 31⟩ = ⟨2027, 3, 31⟩ ∧
    terminNachFrist ⟨2027, 1, 1⟩ = ⟨2027, 11, 30⟩ ∧
    terminNachFrist ⟨2027, 9, 1⟩ = ⟨2028, 3, 31⟩ := by
  decide

/-! ## Gründe der Kündigung eines Generalpachtvertrags (§ 6 Abs 2, 3, § 7 Abs 4) -/

/-- Die Gründe des § 6 Abs 2 lit a bis f (nur als Aufzählung; die Wertungen in den Gründen sind nicht modelliert, siehe ‚Nicht modelliert‘;
    die Jahresschwelle der lit b: `bebauungInnerhalbEinesJahres`).
    @key 10011324/p6/abs2/satz1, 10011324/p6/abs2/lita, 10011324/p6/abs2/litb, 10011324/p6/abs2/litc, 10011324/p6/abs2/litd
    @key 10011324/p6/abs2/lite, 10011324/p6/abs2/litf -/
inductive GeneralpachtGrund where
  /-- lit a: Eigenbedarf zur erwerbsmäßigen land- oder forstwirtschaftlichen, gärtnerischen oder gewerblichen Nutzung. -/
  | a
  /-- lit b: Bebauung innerhalb eines Jahres oder anderweitige Verwendung im öffentlichen Interesse. -/
  | b
  /-- lit c: dringender Eigenbedarf für andere Zwecke, mit Ersatzgrundstück. -/
  | c
  /-- lit d: Zahlungsrückstand von mehr als drei Monaten nach Mahnung. -/
  | d
  /-- lit e: keine Unterverpachtung oder keine kleingärtnerische Nutzung. -/
  | e
  /-- lit f: unverhältnismäßig größerer Nachteil des Verpächters. -/
  | f
  deriving DecidableEq, Repr

/-- § 6 Abs 2 und 3: Ein Grund ist zulässig; bei unbestimmter Zeit jeder der sechs, bei bestimmter Zeit nur lit b, d, e und f
    („vor Ablauf der Vertragsdauer“).
    @key 10011324/p6/abs3 -/
def grundZulaessig (befristet : Bool) (g : GeneralpachtGrund) : Bool :=
  if befristet then
    match g with
    | .b | .d | .e | .f => true
    | .a | .c => false
  else true

/-- § 7 Abs 4: Das Grundstück ist nur Zug um Zug gegen Entschädigung zu räumen, wenn die Kündigung aus lit a, b, c oder f
    wirksam ist.
    @key 10011324/p7/abs4 -/
def entschaedigungZugUmZug (g : GeneralpachtGrund) : Bool :=
  match g with
  | .a | .b | .c | .f => true
  | .d | .e => false

/-- *Ausgewiesen* (entfaltet nur die Definition `grundZulaessig`): § 6 Abs 3: Bei bestimmter Zeit sind die zulässigen Gründe eine Teilmenge der Gründe bei unbestimmter Zeit. -/
theorem befristet_teilmenge (g : GeneralpachtGrund) (_h : grundZulaessig true g = true) : grundZulaessig false g = true := by
  simp [grundZulaessig]

/-- **§ 7 Abs 4:** Den Ausspruch „Zug um Zug“ gegen Entschädigung verlangt § 7 Abs 4 genau bei den Gründen lit a, b, c und f;
    bei lit d und e verlangt ihn § 7 Abs 4 nicht (ob dort sonst eine Entschädigung zusteht, entscheidet das Modell nicht). -/
theorem zugUmZug_nur_bei_a_b_c_f (g : GeneralpachtGrund) :
    entschaedigungZugUmZug g = false ↔ g = .d ∨ g = .e := by
  cases g <;> simp [entschaedigungZugUmZug]

/-- Beispiele (Nicht-Leerheit): lit a bei bestimmter Zeit unzulässig, bei unbestimmter zulässig; lit d zulässig. -/
theorem grund_beispiele :
    grundZulaessig true .a = false ∧ grundZulaessig false .a = true ∧ grundZulaessig true .d = true ∧
    entschaedigungZugUmZug .c = true ∧ entschaedigungZugUmZug .e = false := by
  decide

/-! ## Die Ein-Jahres-Schwellen (§ 6 Abs 2 lit b, § 12 Abs 2 lit d) -/

/-- Beide Lesarten zu einer Wertung: stimmen sie überein, steht das Ergebnis fest, sonst `offen` (Lesart A und Lesart B einer Rechenvorschrift
    stehen nicht fest). -/
def beideLesarten (a b : Wertung) : Wertung := if a = b then a else .offen

/-- § 6 Abs 2 lit b: Das Grundstück soll „innerhalb eines Jahres“ der Bebauung zugeführt werden: Der geplante Tag liegt höchstens ein Jahr
    nach `beginn` (Jahrestag eingeschlossen; Klemmregel, § 902 ABGB). Beginn der Jahresfrist: nicht gesagt, siehe `bebauungInnerhalbEinesJahresW`.
    Das „Glaubhaftmachen“ der Durchführung ist nicht modelliert.
    @key 10011324/p6/abs2/litb -/
def bebauungInnerhalbEinesJahres (beginn geplant : Datum) : Bool :=
  Datum.le geplant (Datum.plusMonate beginn 12)

/-- § 6 Abs 2 lit b mit beiden Lesarten zum Beginn der Jahresfrist: ab dem Zugang der Kündigung oder ab dem Kündigungstermin (Ende des
    Pachtverhältnisses). `ja` nach beiden, `nein` nach beiden, sonst `offen`. -/
def bebauungInnerhalbEinesJahresW (zugang termin geplant : Datum) : Wertung :=
  beideLesarten (Wertung.ofBool (bebauungInnerhalbEinesJahres zugang geplant)) (Wertung.ofBool (bebauungInnerhalbEinesJahres termin geplant))

/-- **Beide Seiten der Jahresgrenze** (§ 6 Abs 2 lit b): Zugang 15. Jänner 2027, Termin 31. Dezember 2027. Bebauung am 15. Jänner 2028: `ja` (genau ein Jahr
    nach dem Zugang); am 16. Jänner 2028: `offen` (nach dem Zugang mehr als ein Jahr, nach dem Termin weniger); am 31. Dezember 2028: `offen`; am
    1. Jänner 2029: `nein`. In der Bool-Sicht: ab Zugang am 15. Jänner 2028 ja, am 16. nein. -/
theorem bebauung_jahresgrenze :
    bebauungInnerhalbEinesJahresW ⟨2027, 1, 15⟩ ⟨2027, 12, 31⟩ ⟨2028, 1, 15⟩ = .ja ∧
    bebauungInnerhalbEinesJahresW ⟨2027, 1, 15⟩ ⟨2027, 12, 31⟩ ⟨2028, 1, 16⟩ = .offen ∧
    bebauungInnerhalbEinesJahresW ⟨2027, 1, 15⟩ ⟨2027, 12, 31⟩ ⟨2028, 12, 31⟩ = .offen ∧
    bebauungInnerhalbEinesJahresW ⟨2027, 1, 15⟩ ⟨2027, 12, 31⟩ ⟨2029, 1, 1⟩ = .nein ∧
    bebauungInnerhalbEinesJahres ⟨2027, 1, 15⟩ ⟨2028, 1, 15⟩ = true ∧
    bebauungInnerhalbEinesJahres ⟨2027, 1, 15⟩ ⟨2028, 1, 16⟩ = false := by
  decide

/-- § 12 Abs 2 lit d: Der Unterpächter hat den Kleingarten am Stichtag **länger als ein Jahr** seit `seit` nicht im Sinne des § 1 Abs 1 verwendet:
    Der Stichtag liegt nach dem Jahrestag (`Datum.plusMonate`, Klemmregel). Am Jahrestag selbst ist es noch nicht „länger als ein Jahr“. Ein Zustand,
    keine Handlung vor Fristablauf: keine Verschiebung des Jahrestags auf einen Werktag. Der zweite Fall der lit d (Bewirtschaftungsmängel trotz
    Mahnung innerhalb einer angemessenen Frist) ist nicht modelliert.
    @key 10011324/p12/abs2/litd -/
def laengerAlsEinJahrNichtVerwendet (seit stichtag : Datum) : Bool :=
  Datum.lt (Datum.plusMonate seit 12) stichtag

/-- § 12 Abs 2 lit d erster Fall: nicht verwendet seit mehr als einem Jahr, „ohne zwingenden Grund“ (Wertung des Aufrufers). -/
def nichtverwendungWichtigerGrund (seit stichtag : Datum) (zwingenderGrund : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (laengerAlsEinJahrNichtVerwendet seit stichtag)) (Wertung.nicht zwingenderGrund)

/-- **Beide Seiten der Jahresgrenze** (§ 12 Abs 2 lit d): Nicht verwendet seit 15. Jänner 2026: am 15. Jänner 2027 noch nicht länger als ein Jahr, am 16. schon
    (mit zwingendem Grund `nein`, ohne `ja`, offen `offen`). Seit 29. Februar 2024: der Jahrestag ist nach der Klemmregel der 28. Februar 2025; am 28. Februar noch nicht,
    am 1. März 2025 länger. -/
theorem nichtverwendung_jahresgrenze :
    nichtverwendungWichtigerGrund ⟨2026, 1, 15⟩ ⟨2027, 1, 15⟩ .nein = .nein ∧
    nichtverwendungWichtigerGrund ⟨2026, 1, 15⟩ ⟨2027, 1, 16⟩ .nein = .ja ∧
    nichtverwendungWichtigerGrund ⟨2026, 1, 15⟩ ⟨2027, 1, 16⟩ .ja = .nein ∧
    nichtverwendungWichtigerGrund ⟨2026, 1, 15⟩ ⟨2027, 1, 16⟩ .offen = .offen ∧
    nichtverwendungWichtigerGrund ⟨2024, 2, 29⟩ ⟨2025, 2, 28⟩ .nein = .nein ∧
    nichtverwendungWichtigerGrund ⟨2024, 2, 29⟩ ⟨2025, 3, 1⟩ .nein = .ja := by
  decide

/-! ## Zahlungsrückstand (§ 6 Abs 2 lit d, § 7 Abs 5, § 12 Abs 2 lit a, Abs 6) -/

/-- Beispielkalender für die Sätze dieses Moduls: die Feiertage des § 7 Abs 2 ARG für jedes Jahr, die Notifikation des Karfreitags
    offen (`Grundlagen.Fristende.argKalender`). -/
def beispielKalender : Fristende.Fristkalender := Fristende.argKalender .offen

/-- Das Ende einer Frist von `monate` Monaten ab dem Tag `beginn`: rechnerisch mit `Datum.plusMonate` (Klemmregel, § 902 Abs 2
    ABGB), ein Ende an einem freien Tag rückt nach der Regel `r` im Kalender `k` (`Grundlagen.Fristende`; im Zivilrecht
    `Regel.zivilrecht`, Art 5 EuFrÜb). Nur für Fristen, vor deren Ablauf eine Handlung vorzunehmen ist. -/
def fristEndeAb (r : Fristende.Regel) (k : Fristende.Fristkalender) (beginn : Datum) (monate : Nat) : Fristende.Ende :=
  r.ende k (Datum.plusMonate beginn monate).toTag

/-- Der rechnerisch letzte Zugangstag (als Tageszahl) einer Kündigung zum Termin `termin` mit Frist von `monate` Monaten: der späteste Tag, dessen Frist
    (`fristGewahrt`) nicht nach dem Termin endet, von hinten gesucht (höchstens 400 Tage zurück). -/
def letzterZugangSuche (termin : Datum) (monate : Nat) : Nat → Nat → Nat
  | 0, t => t
  | n + 1, t => if fristGewahrt (Datum.ofTag t) termin monate then t else letzterZugangSuche termin monate n (t - 1)

/-- Der rechnerisch letzte Zugangstag zum Termin `termin` bei einer Frist von `monate` Monaten (als Tageszahl). -/
def letzterZugang (termin : Datum) (monate : Nat) : Nat := letzterZugangSuche termin monate 400 termin.toTag

/-- Rückgerechnete Kündigungsfrist mit beiden Lesarten (`Fristfunktion.rueckwaerts`, Art 5 EuFrÜb gilt rückwärts nicht): `ja`, wenn der Zugang spätestens am **vorangehenden
    Werktag** des rechnerisch letzten Zugangstags liegt (10 ObS 90/20p: Ob § 903 Satz 3 ABGB spiegelbildlich gilt, ist offen); `offen`, wenn er nach
    diesem, aber nicht nach dem rechnerisch letzten Tag liegt (ein Sonntag oder Feiertag am Ende der Frist; endet sie an einem Samstag, bleibt er das Ende, siehe `Fristende.samstag_rueckwaerts`); sonst `nein`. Der nächste Werktag ist keine Lesart. Der Karfreitag ist bei der Suche des
    vorangehenden Werktags kein freier Tag (`Fristende.vorangehenderWerktag` rechnet wie § 903 Satz 3 ABGB: nur Sonntag und anerkannter Feiertag sind frei, der Samstag ist ein Werktag, der Karfreitag kein Feiertag nach dem ARG). -/
def fristGewahrtW (k : Fristende.Fristkalender) (zugang termin : Datum) (monate : Nat) : Wertung :=
  (Fristende.Fristfunktion.rueckwaerts.ende k (letzterZugang termin monate)).rechtzeitig zugang.toTag

/-- § 12 Abs 1 mit beiden Lesarten zum letzten Zugangstag an einem freien Tag (`fristGewahrtW`); ein anderer Termin als
    31. März oder 30. November ist `nein` (RS0075143). Grund und Form prüft die Funktion nicht. -/
def unterpachtTerminW (k : Fristende.Fristkalender) (zugang termin : Datum) : Wertung :=
  if istUnterpachtTermin termin then fristGewahrtW k zugang termin 3 else .nein

/-- § 6 Abs 1 mit beiden Lesarten zum letzten Zugangstag an einem freien Tag (`fristGewahrtW`): `ja`, wenn Termin und Frist auch bei Vorverlegung auf den
    vorangehenden Werktag gewahrt sind, `offen`, wenn nur im rechnerischen Fall (`generalpachtTerminGewahrt`), sonst `nein`; ein
    Tag, der kein Termin ist, ist `nein`. Grund und gerichtliche Form prüft die Funktion nicht. -/
def generalpachtTerminW (k : Fristende.Fristkalender) (dringlichkeitBestaetigt : Bool) (zugang termin : Datum) : Wertung :=
  if istGeneralpachtTermin dringlichkeitBestaetigt termin then
    fristGewahrtW k zugang termin (if dringlichkeitBestaetigt then 3 else 6)
  else .nein

/-- **Die Lesarten unterscheiden sich** (§ 12 Abs 1, Rückwärtsfrist): Termin 31. März 2029. Der rechnerisch letzte Zugangstag
    ist Sonntag, 31. Dezember 2028; der vorangehende Werktag ist der Samstag, 30. Dezember. Zugang bis zum 30. Dezember: `ja`; am Sonntag, 31. Dezember: `offen`
    (nur rechnerisch rechtzeitig); am 1. Jänner (Neujahr) und 2. Jänner: `nein` (der nächste Werktag ist keine Lesart). 2027 (letzter Zugangstag Donnerstag, 31. Dezember
    2026) ist der 31. Dezember `ja`, der 1. Jänner `nein`. -/
theorem unterpacht_feiertag_lesarten :
    unterpachtTerminW beispielKalender ⟨2028, 12, 29⟩ ⟨2029, 3, 31⟩ = .ja ∧
    unterpachtTerminW beispielKalender ⟨2028, 12, 30⟩ ⟨2029, 3, 31⟩ = .ja ∧
    unterpachtTerminW beispielKalender ⟨2028, 12, 31⟩ ⟨2029, 3, 31⟩ = .offen ∧
    unterpachtTerminW beispielKalender ⟨2029, 1, 1⟩ ⟨2029, 3, 31⟩ = .nein ∧
    unterpachtTerminW beispielKalender ⟨2029, 1, 2⟩ ⟨2029, 3, 31⟩ = .nein ∧
    unterpachtTerminGewahrt ⟨2028, 12, 31⟩ ⟨2029, 3, 31⟩ = true ∧ unterpachtTerminGewahrt ⟨2029, 1, 1⟩ ⟨2029, 3, 31⟩ = false ∧
    unterpachtTerminW beispielKalender ⟨2026, 12, 31⟩ ⟨2027, 3, 31⟩ = .ja ∧
    unterpachtTerminW beispielKalender ⟨2027, 1, 1⟩ ⟨2027, 3, 31⟩ = .nein ∧
    unterpachtTerminW beispielKalender ⟨2027, 1, 1⟩ ⟨2027, 4, 30⟩ = .nein := by
  decide +kernel

/-- **Die Lesarten unterscheiden sich auch beim Generalpachtvertrag** (§ 6 Abs 1, Rückwärtsfrist). Termin 31. Dezember 2024, halbjährige Frist:
    Der rechnerisch letzte Zugangstag ist Sonntag, 30. Juni 2024; der vorangehende Werktag ist der Samstag, 29. Juni. Zugang bis zum 29. Juni: `ja`; am Sonntag, 30. Juni: `offen`
    (die Bool-Sicht gibt für den 30. Juni `true`); am Montag, 1. Juli: `nein`. Mit bestätigter Dringlichkeit, Termin 30. Juni 2024:
    letzter Zugangstag ist der Ostersonntag, 31. März; der vorangehende Werktag ist der Samstag, 30. März (der Karfreitag, 29. März, ist ein Werktag dieser Rechnung, ob er frei ist, ist offen, siehe `Fristende`, spielt hier aber keine Rolle). Zugang am 29. und 30. März `ja`, am
    Ostersonntag `offen`, am Ostermontag, 1. April, `nein`. Ein Tag, der kein Termin ist, ist `nein` (30. September ohne Dringlichkeit, 31. Mai mit Dringlichkeit). -/
theorem generalpacht_feiertag_lesarten :
    generalpachtTerminW beispielKalender false ⟨2024, 6, 28⟩ ⟨2024, 12, 31⟩ = .ja ∧
    generalpachtTerminW beispielKalender false ⟨2024, 6, 29⟩ ⟨2024, 12, 31⟩ = .ja ∧
    generalpachtTerminW beispielKalender false ⟨2024, 6, 30⟩ ⟨2024, 12, 31⟩ = .offen ∧
    generalpachtTerminW beispielKalender false ⟨2024, 7, 1⟩ ⟨2024, 12, 31⟩ = .nein ∧
    generalpachtTerminGewahrt false ⟨2024, 6, 30⟩ ⟨2024, 12, 31⟩ = true ∧ generalpachtTerminGewahrt false ⟨2024, 7, 1⟩ ⟨2024, 12, 31⟩ = false ∧
    generalpachtTerminW beispielKalender true ⟨2024, 3, 29⟩ ⟨2024, 6, 30⟩ = .ja ∧
    generalpachtTerminW beispielKalender true ⟨2024, 3, 30⟩ ⟨2024, 6, 30⟩ = .ja ∧
    generalpachtTerminW beispielKalender true ⟨2024, 3, 31⟩ ⟨2024, 6, 30⟩ = .offen ∧
    generalpachtTerminW beispielKalender true ⟨2024, 4, 1⟩ ⟨2024, 6, 30⟩ = .nein ∧
    generalpachtTerminW beispielKalender false ⟨2024, 1, 1⟩ ⟨2024, 9, 30⟩ = .nein ∧
    generalpachtTerminW beispielKalender true ⟨2024, 1, 1⟩ ⟨2024, 5, 31⟩ = .nein ∧
    generalpachtTerminW beispielKalender false ⟨2027, 6, 30⟩ ⟨2027, 12, 31⟩ = .ja ∧
    generalpachtTerminW beispielKalender false ⟨2027, 7, 1⟩ ⟨2027, 12, 31⟩ = .nein := by
  decide +kernel

/-- **Weit zu spät ist `nein`** (`fristGewahrtW`): Termin 30. November 2027, Zugang am 30. September
    (lange nach dem letzten Zugangstag, dem 31. August) und am 1. September (ein Tag nach dem letzten Zugangstag, Dienstag, 31. August; der 1. September ist ein Mittwoch). -/
theorem frist_weit_zu_spaet :
    unterpachtTerminW beispielKalender ⟨2027, 9, 30⟩ ⟨2027, 11, 30⟩ = .nein ∧
    unterpachtTerminW beispielKalender ⟨2027, 9, 1⟩ ⟨2027, 11, 30⟩ = .nein ∧
    unterpachtTerminW beispielKalender ⟨2027, 8, 31⟩ ⟨2027, 11, 30⟩ = .ja := by
  decide +kernel

/-- Der Rückstand dauert nach einer Mahnung am Tag `mahnung` am Stichtag länger als `monate` Monate (`ja`): Eine Zahlung am
    Stichtag läge nach dem Ende der Frist (`fristEndeAb`; die Zahlung ist die Handlung vor Ablauf der Frist, darum rückt ein Ende an
    einem freien Tag nach der Regel `r`). `offen` nur, wenn das Ende auf einen Karfreitag fällt und dessen Notifikation offen ist.
    **Lesart:** Die Frist läuft ab der (eingeschriebenen) Mahnung; der Wortlaut („trotz einer [...] Mahnung [...] länger als
    drei Monate im Rückstande bleibt“) nennt den Beginn nicht ausdrücklich; die Lesart ab Fälligkeit rechnet `rueckstandUeberFristW`.
    @key 10011324/p6/abs2/litd, 10011324/p12/abs2/lita -/
def rueckstandUeberFrist (r : Fristende.Regel) (k : Fristende.Fristkalender) (mahnung stichtag : Datum) (monate : Nat) : Wertung :=
  Wertung.nicht ((fristEndeAb r k mahnung monate).rechtzeitig stichtag.toTag)

/-- § 12 Abs 2 lit a: Der Rückstand des Unterpächters dauert nach der Mahnung länger als einen Monat (`ja`; das ist der Tatbestand des
    Kündigungsgrundes, nicht der Verzug, der schon mit der Fälligkeit beginnt; Lesart zum Fristbeginn: siehe `rueckstandUeberFrist`). -/
def unterpaechterRueckstandUeberFrist (r : Fristende.Regel) (k : Fristende.Fristkalender) (mahnung stichtag : Datum) : Wertung :=
  rueckstandUeberFrist r k mahnung stichtag 1

/-- § 6 Abs 2 lit d: Der Rückstand des Generalpächters dauert nach der Mahnung länger als drei Monate (`ja`; Tatbestand des
    Kündigungsgrundes, nicht der Verzug; Lesart zum Fristbeginn: siehe `rueckstandUeberFrist`). -/
def generalpaechterRueckstandUeberFrist (r : Fristende.Regel) (k : Fristende.Fristkalender) (mahnung stichtag : Datum) : Wertung :=
  rueckstandUeberFrist r k mahnung stichtag 3

/-- Der Rückstand dauert am Stichtag länger als `monate` Monate, mit beiden Lesarten zum Beginn der Frist (`rueckstandUeberFrist`): ab der
    Mahnung (`mahnung`) oder ab der Fälligkeit (`faelligkeit`; die Mahnung erfolgt „nach Eintritt der Fälligkeit“, also nicht vor ihr). `ja`
    nach beiden Lesarten, `nein` nach beiden, sonst `offen`. Der Wortlaut („trotz einer nach Eintritt der Fälligkeit […] erfolgten Mahnung […]
    länger als drei Monate im Rückstande bleibt“) lässt beides zu. -/
def rueckstandUeberFristW (r : Fristende.Regel) (k : Fristende.Fristkalender) (faelligkeit mahnung stichtag : Datum) (monate : Nat) :
    Wertung :=
  beideLesarten (rueckstandUeberFrist r k mahnung stichtag monate) (rueckstandUeberFrist r k faelligkeit stichtag monate)

/-- **Die Lesarten zum Fristbeginn unterscheiden sich** (§ 12 Abs 2 lit a, ein Monat): Fälligkeit 1. Jänner 2027, Mahnung 15. Jänner. Am Montag, 1. Februar
    ist der Rückstand nach beiden Lesarten noch nicht länger als einen Monat (`nein`); am 5. Februar ist er ab Fälligkeit länger, ab Mahnung
    noch nicht (`offen`); am 16. Februar nach beiden (`ja`). Beim Generalpächter (drei Monate) entsprechend: am 5. April `offen`, am 16. April `ja`. -/
theorem rueckstand_lesarten :
    rueckstandUeberFristW .zivilrecht beispielKalender ⟨2027, 1, 1⟩ ⟨2027, 1, 15⟩ ⟨2027, 2, 1⟩ 1 = .nein ∧
    rueckstandUeberFristW .zivilrecht beispielKalender ⟨2027, 1, 1⟩ ⟨2027, 1, 15⟩ ⟨2027, 2, 5⟩ 1 = .offen ∧
    rueckstandUeberFristW .zivilrecht beispielKalender ⟨2027, 1, 1⟩ ⟨2027, 1, 15⟩ ⟨2027, 2, 16⟩ 1 = .ja ∧
    rueckstandUeberFristW .zivilrecht beispielKalender ⟨2027, 1, 1⟩ ⟨2027, 1, 15⟩ ⟨2027, 4, 5⟩ 3 = .offen ∧
    rueckstandUeberFristW .zivilrecht beispielKalender ⟨2027, 1, 1⟩ ⟨2027, 1, 15⟩ ⟨2027, 4, 16⟩ 3 = .ja := by
  decide

/-- **Beide Seiten der Grenzen:** Mahnung am 15. Jänner 2027: Beim Unterpächter dauert der Rückstand am Montag, 15. Februar noch
    nicht länger als einen Monat, am 16. Februar schon; beim Generalpächter am Donnerstag, 15. April noch nicht länger als drei Monate,
    am 16. April schon (beide Enden sind Werktage). -/
theorem rueckstand_grenzen :
    unterpaechterRueckstandUeberFrist .zivilrecht beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 2, 15⟩ = .nein ∧
    unterpaechterRueckstandUeberFrist .zivilrecht beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 2, 16⟩ = .ja ∧
    generalpaechterRueckstandUeberFrist .zivilrecht beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 4, 15⟩ = .nein ∧
    generalpaechterRueckstandUeberFrist .zivilrecht beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 4, 16⟩ = .ja := by
  decide

/-- **Ende am Samstag:** Mahnung am 13. Februar 2027: Der Monat endet rechnerisch am Samstag, 13. März, und rückt auf Montag,
    15. März (Art 5 EuFrÜb); am 15. März dauert der Rückstand noch nicht länger als einen Monat, am 16. März schon. Nach
    § 903 Satz 3 ABGB allein (der Samstag ist dort kein freier Tag) wäre es schon am 14. März so. -/
theorem rueckstand_samstag :
    unterpaechterRueckstandUeberFrist .zivilrecht beispielKalender ⟨2027, 2, 13⟩ ⟨2027, 3, 15⟩ = .nein ∧
    unterpaechterRueckstandUeberFrist .zivilrecht beispielKalender ⟨2027, 2, 13⟩ ⟨2027, 3, 16⟩ = .ja ∧
    unterpaechterRueckstandUeberFrist .abgb903 beispielKalender ⟨2027, 2, 13⟩ ⟨2027, 3, 14⟩ = .ja := by
  decide

/-- **§ 12 Abs 2 lit a gegen § 6 Abs 2 lit d:** Dauert der Rückstand eines Generalpächters länger als drei Monate, dann bei
    gleicher Mahnung der eines Unterpächters erst recht länger als einen Monat; die Umkehrung gilt nicht. Hier als Beispiel für den Gegensatz
    (der Satz für jedes Datum: `rueckstand_general_ja_unter_ja`). -/
theorem rueckstandsfrist_beispiele :
    generalpaechterRueckstandUeberFrist .zivilrecht beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 4, 16⟩ = .ja ∧
    unterpaechterRueckstandUeberFrist .zivilrecht beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 4, 16⟩ = .ja ∧
    unterpaechterRueckstandUeberFrist .zivilrecht beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 3, 1⟩ = .ja ∧
    generalpaechterRueckstandUeberFrist .zivilrecht beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 3, 1⟩ = .nein := by
  decide

/-- Hilfssatz zu `rueckstand_general_ja_unter_ja`: Liegt der späteste mögliche Fristablauf von `a` nicht nach dem von `b` (und ist bei `a` das früheste nicht nach dem spätesten), dann folgt aus
    „der Rückstand dauert nach `b` länger“ (`nicht (b.rechtzeitig tag) = ja`) dasselbe für `a`. Ausgewiesen als Hilfssatz über `Ende`, keine Aussage über das Gesetz. -/
theorem nicht_rechtzeitig_ja_mono (a b : Fristende.Ende) (tag : AVG.Fristen.Tag) (ha : a.frueh ≤ a.spaet) (hs : a.spaet ≤ b.spaet)
    (h : Wertung.nicht (b.rechtzeitig tag) = .ja) : Wertung.nicht (a.rechtzeitig tag) = .ja := by
  cases a with
  | am t =>
    cases b with
    | am u =>
      simp only [Fristende.Ende.spaet] at hs
      try simp only [Fristende.Ende.spaet, Fristende.Ende.frueh] at ha
      simp only [Fristende.Ende.rechtzeitig, Wertung.ofBool, Wertung.nicht] at h ⊢
      by_cases h1 : tag ≤ u <;> by_cases h2 : tag ≤ t <;> simp [h1, h2] at h ⊢ <;> (unfold AVG.Fristen.Tag at *; omega)
    | offen f s =>
      simp only [Fristende.Ende.spaet] at hs
      try simp only [Fristende.Ende.spaet, Fristende.Ende.frueh] at ha
      simp only [Fristende.Ende.rechtzeitig, Wertung.ofBool, Wertung.nicht] at h ⊢
      by_cases h1 : tag ≤ f <;> by_cases h2 : s < tag <;> by_cases h3 : tag ≤ t <;> simp [h1, h2, h3] at h ⊢ <;> (unfold AVG.Fristen.Tag at *; omega)
  | offen f s =>
    cases b with
    | am u =>
      simp only [Fristende.Ende.spaet] at hs
      try simp only [Fristende.Ende.spaet, Fristende.Ende.frueh] at ha
      simp only [Fristende.Ende.rechtzeitig, Wertung.ofBool, Wertung.nicht] at h ⊢
      by_cases h1 : tag ≤ u <;> by_cases h2 : tag ≤ f <;> by_cases h3 : s < tag <;> simp [h1, h2, h3] at h ⊢ <;> (unfold AVG.Fristen.Tag at *; omega)
    | offen f' s' =>
      simp only [Fristende.Ende.spaet] at hs
      try simp only [Fristende.Ende.spaet, Fristende.Ende.frueh] at ha
      simp only [Fristende.Ende.rechtzeitig, Wertung.nicht] at h ⊢
      by_cases h1 : tag ≤ f' <;> by_cases h2 : s' < tag <;> by_cases h3 : tag ≤ f <;> by_cases h4 : s < tag <;>
        simp [h1, h2, h3, h4] at h ⊢ <;> (unfold AVG.Fristen.Tag at *; omega)

/-- **§ 6 Abs 2 lit d gegen § 12 Abs 2 lit a, für jede Mahnung (Lesart: Frist ab der Mahnung, `rueckstandUeberFrist`):** Dauert der
    Rückstand eines Generalpächters nach der Mahnung länger als drei Monate (`ja`), dann bei gleicher Mahnung, gleichem Stichtag,
    gleicher Regel und gleichem Fristkalender für freie Tage auch der eines Unterpächters länger als einen Monat; die Umkehrung gilt nicht
    (`rueckstandsfrist_beispiele`). Voraussetzung ist ein gültiges Datum der Mahnung ab dem Jahr 2000 (`Datum.plusMonate_mono_monate`).
    Das gilt auch bei offener Notifikation des Karfreitags, weil nur das späteste mögliche Ende verglichen wird. -/
theorem rueckstand_general_ja_unter_ja (r : Fristende.Regel) (k : Fristende.Fristkalender) (mahnung stichtag : Datum)
    (hg : mahnung.gueltig = true) (h2000 : 2000 ≤ mahnung.jahr)
    (h : generalpaechterRueckstandUeberFrist r k mahnung stichtag = .ja) :
    unterpaechterRueckstandUeberFrist r k mahnung stichtag = .ja := by
  have hm := Datum.plusMonate_mono_monate mahnung 1 3 hg h2000 (by omega)
  have he := (Fristende.ende_mono r k _ _ hm).2
  exact nicht_rechtzeitig_ja_mono _ _ _ (Fristende.ende_frueh_le_spaet r k _) he h

/-- Nicht-Leerheit zu `rueckstand_general_ja_unter_ja` (die Voraussetzungen sind erfüllbar; das Ergebnis steht schon in
    `rueckstandsfrist_beispiele`): Mahnung am 15. Januar 2027, Stichtag 16. April 2027: Beide Rückstände dauern
    länger als die Frist. -/
example : unterpaechterRueckstandUeberFrist .zivilrecht beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 4, 16⟩ = .ja :=
  rueckstand_general_ja_unter_ja _ _ _ _ (by decide) (by decide)
    (by decide)

/-- § 7 Abs 5 Satz 1 und § 12 Abs 6 Satz 1: Die **Bestimmung ordnet die Aufhebung der Kündigung an** (`ja`), wenn sie nur auf den
    Zahlungsrückstand gestützt ist, der geschuldete Betrag vor Schluss der Verhandlung erster Instanz gezahlt ist (bei § 7 Abs 5 auch
    durch die Unterpächter an Stelle des Generalpächters; `bezahltVorSchluss` fasst beides zusammen) und kein grobes Verschulden
    vorliegt. Fehlt eine Voraussetzung, ist das Ergebnis `offen`: Die Bestimmungen sind „Wenn …, ist die Kündigung aufzuheben“-Normen und sagen
    nicht, dass sonst nie aufgehoben wird (die Kündigung kann etwa am fehlenden Grund oder Termin scheitern); sie schweigen dazu (Schweigen
    ist nicht „nein“, AGENTS 3.2). Auch ein offenes oder bejahtes grobes Verschulden gibt `offen`: Es verhindert nur diese Folge.
    @key 10011324/p7/abs5/satz1, 10011324/p12/abs6/satz1 -/
def aufhebungNachAbs5Abs6 (nurRueckstandsgrund bezahltVorSchluss : Bool) (grobesVerschulden : Wertung) : Wertung :=
  if nurRueckstandsgrund && bezahltVorSchluss && grobesVerschulden = .nein then .ja else .offen

/-- Die Ausgänge: `ja` nur, wenn alle drei Voraussetzungen feststehen; sonst `offen` (nie `nein`). -/
theorem aufhebung_ausgaenge :
    aufhebungNachAbs5Abs6 true true .nein = .ja ∧ aufhebungNachAbs5Abs6 true true .ja = .offen ∧
    aufhebungNachAbs5Abs6 true true .offen = .offen ∧ aufhebungNachAbs5Abs6 false true .nein = .offen ∧
    aufhebungNachAbs5Abs6 true false .nein = .offen ∧ aufhebungNachAbs5Abs6 false false .offen = .offen := by
  decide

/-- **§ 7 Abs 5 Satz 1 „nur aus dem Grunde“:** `ja` nur, wenn alle drei Voraussetzungen vorliegen. -/
theorem aufhebung_ja_nur_bei_allen_voraussetzungen (nur bezahlt : Bool) (w : Wertung)
    (h : aufhebungNachAbs5Abs6 nur bezahlt w = .ja) : nur = true ∧ bezahlt = true ∧ w = .nein := by
  unfold aufhebungNachAbs5Abs6 at h
  by_cases c : (nur && bezahlt && decide (w = .nein)) = true
  · simp only [Bool.and_eq_true, decide_eq_true_eq] at c
    exact ⟨c.1.1, c.1.2, c.2⟩
  · simp [c] at h

/-- **Schweigen ist nicht „nein“:** Die Bestimmungen liefern nie `nein`; ob eine Kündigung ohne diese Voraussetzungen aufzuheben ist,
    regeln sie nicht. -/
theorem aufhebung_nie_nein (nur bezahlt : Bool) (w : Wertung) : aufhebungNachAbs5Abs6 nur bezahlt w ≠ .nein := by
  unfold aufhebungNachAbs5Abs6
  split <;> simp

/-- Monotonie: Wird das Verschulden entschieden, bleibt ein schon bestimmtes Ergebnis gleich. -/
theorem aufhebung_monoton (n b : Bool) {w w' : Wertung} (h : Verfeinert w w') :
    Verfeinert (aufhebungNachAbs5Abs6 n b w) (aufhebungNachAbs5Abs6 n b w') := by
  unfold Verfeinert at *
  rcases h with h | h
  · subst h
    cases n <;> cases b <;> simp [aufhebungNachAbs5Abs6]
  · subst h
    exact Or.inr rfl

/-! ## Verfristung von Verhalten (§ 12 Abs 4) -/

/-- Die wichtigen Gründe des § 12 Abs 2 lit a bis e (nur als Aufzählung; die Wertungen sind nicht modelliert, die Jahresschwelle der lit d:
    `laengerAlsEinJahrNichtVerwendet`).
    @key 10011324/p12/abs2/satz1, 10011324/p12/abs2/satz2, 10011324/p12/abs2/lita, 10011324/p12/abs2/litb, 10011324/p12/abs2/litc
    @key 10011324/p12/abs2/litd, 10011324/p12/abs2/lite -/
inductive UnterpachtGrund where
  /-- lit a: Zahlungsrückstand. -/
  | a
  /-- lit b: rücksichtsloses, anstößiges Verhalten. -/
  | b
  /-- lit c: strafbare Handlung gegen Eigentum, Sittlichkeit oder körperliche Sicherheit. -/
  | c
  /-- lit d: Nichtverwendung länger als ein Jahr oder Bewirtschaftungsmängel. -/
  | d
  /-- lit e: erwerbsmäßige Nutzung oder Verstoß gegen § 3 Abs 1 oder 3. -/
  | e
  deriving DecidableEq, Repr

/-- § 12 Abs 4: Das Verhalten am Tag `verhalten` kann bei lit b und c nicht mehr herangezogen werden (`ja`), wenn bei einer
    Kündigung am Stichtag mehr als ein halbes Jahr verstrichen ist: Der Stichtag liegt nach dem Ende der Frist von sechs Monaten
    (`fristEndeAb`; die Kündigung ist die Handlung vor Ablauf, darum rückt ein Ende an einem freien Tag nach der Regel `r`; Lesart wie
    in `rueckstandUeberFrist`). Bei den anderen Gründen gilt Abs 4 nicht (`nein`: nicht nach Abs 4 verfristet).
    @key 10011324/p12/abs4 -/
def verhaltenVerfristet (g : UnterpachtGrund) (r : Fristende.Regel) (k : Fristende.Fristkalender) (verhalten stichtag : Datum) :
    Wertung :=
  match g with
  | .b | .c => Wertung.nicht ((fristEndeAb r k verhalten 6).rechtzeitig stichtag.toTag)
  | .a | .d | .e => .nein

/-- **§ 12 Abs 4, beide Seiten der Grenze:** Verhalten am 15. Jänner 2027: am Donnerstag, 15. Juli noch nicht verfristet, am
    16. Juli verfristet. Verhalten am 10. Jänner 2027: Das halbe Jahr endet rechnerisch am Samstag, 10. Juli, und rückt auf Montag,
    12. Juli; am 12. Juli noch nicht verfristet, am 13. Juli verfristet. -/
theorem verfristung_grenze :
    verhaltenVerfristet .b .zivilrecht beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 7, 15⟩ = .nein ∧
    verhaltenVerfristet .b .zivilrecht beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 7, 16⟩ = .ja ∧
    verhaltenVerfristet .b .zivilrecht beispielKalender ⟨2027, 1, 10⟩ ⟨2027, 7, 12⟩ = .nein ∧
    verhaltenVerfristet .c .zivilrecht beispielKalender ⟨2027, 1, 10⟩ ⟨2027, 7, 13⟩ = .ja := by
  decide

/-- **§ 12 Abs 4 „lit. b und c“:** Bei lit a, d und e ist nichts nach Abs 4 verfristet (nicht einmal offen), wie spät auch immer. -/
theorem verfristung_nur_b_und_c (g : UnterpachtGrund) (r : Fristende.Regel) (k : Fristende.Fristkalender) (v s : Datum)
    (h : verhaltenVerfristet g r k v s ≠ .nein) : g = .b ∨ g = .c := by
  cases g <;> simp_all [verhaltenVerfristet]

/-! ## Tod des Unterpächters (§ 15) -/

/-- § 15 Abs 1: Die Bereitschaft zum Eintritt ist binnen zwei Monaten nach dem Tod erklärt: rechnerisches Ende mit dem gleichen
    Kalendertag (Klemmregel), ein Ende an einem freien Tag rückt nach der Regel `r` (`fristEndeAb`; im Zivilrecht Art 5 EuFrÜb).
    `offen` nur, wenn das Ende auf einen Karfreitag fällt und dessen Notifikation offen ist. Eine vertraglich längere Frist
    (RS0112512) und die Form der Erklärung sind nicht modelliert.
    @key 10011324/p15/abs1/satz1 -/
def eintrittsErklaerungRechtzeitig (r : Fristende.Regel) (k : Fristende.Fristkalender) (tod erklaerung : Datum) : Wertung :=
  (fristEndeAb r k tod 2).rechtzeitig erklaerung.toTag

/-- **§ 15 Abs 1, beide Seiten der Grenze:** Tod am 15. Jänner 2027: Erklärung am Montag, 15. März rechtzeitig, am 16. März
    nicht mehr. Tod am 31. Dezember 2026: Die zwei Monate enden rechnerisch am Sonntag, 28. Februar 2027 (Klemmregel), und rücken
    auf Montag, 1. März; am 2. März ist es zu spät. Tod am 15. März 2027: Das Ende rückt vom Samstag, 15. Mai über Sonntag und
    Pfingstmontag auf Dienstag, 18. Mai; am 19. Mai ist es zu spät. -/
theorem eintritt_grenzen :
    eintrittsErklaerungRechtzeitig .zivilrecht beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 3, 15⟩ = .ja ∧
    eintrittsErklaerungRechtzeitig .zivilrecht beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 3, 16⟩ = .nein ∧
    Datum.plusMonate ⟨2026, 12, 31⟩ 2 = ⟨2027, 2, 28⟩ ∧
    eintrittsErklaerungRechtzeitig .zivilrecht beispielKalender ⟨2026, 12, 31⟩ ⟨2027, 3, 1⟩ = .ja ∧
    eintrittsErklaerungRechtzeitig .zivilrecht beispielKalender ⟨2026, 12, 31⟩ ⟨2027, 3, 2⟩ = .nein ∧
    eintrittsErklaerungRechtzeitig .zivilrecht beispielKalender ⟨2027, 3, 15⟩ ⟨2027, 5, 18⟩ = .ja ∧
    eintrittsErklaerungRechtzeitig .zivilrecht beispielKalender ⟨2027, 3, 15⟩ ⟨2027, 5, 19⟩ = .nein := by
  decide

/-- Die Beziehung eines Bewerbers zum Verstorbenen (§ 15 Abs 1 Satz 1). -/
inductive Beziehung where
  /-- Ehegatte. -/
  | ehegatte
  /-- Kind. -/
  | kind
  /-- Enkelkind: nach RS0126069 vom Begriff „Kinder der Verstorbenen“ erfasst. -/
  | enkel
  /-- Wahlkind (Lesart: wie ein Kind behandelt, siehe Dateikopf). -/
  | wahlkind
  /-- Verwandter in gerader Linie (außer Kindern und Enkelkindern). -/
  | verwandter
  /-- Andere Person, die in den letzten fünf Jahren an der Bewirtschaftung maßgeblich mitgewirkt hat. -/
  | mitwirkender
  deriving DecidableEq, Repr

/-- Ein Bewerber um den Eintritt, der die Bereitschaft rechtzeitig erklärt hat und zu den Eintrittsberechtigten gehört
    (die Berechtigung ist Eingabe: Der Aufrufer nimmt nur Eintrittsberechtigte auf). -/
structure Bewerber where
  /-- Beziehung zum Verstorbenen. -/
  beziehung : Beziehung
  /-- Der Bewerber hat den Kleingarten bewirtschaftet. Für die erste Gruppe (Ehegatte, Kinder) nach RS0126069 „in den letzten fünf Jahren
      maßgeblich“; für die zweite Gruppe sagt § 15 Abs 1 Satz 3 nur „bewirtschaftet haben“ (Lesart: derselbe Maßstab). -/
  hatBewirtschaftet : Bool
  deriving DecidableEq, Repr

/-- Der Bewerber gehört zur ersten Gruppe: Ehegatte oder Kind (mit Enkelkindern nach RS0126069); ein Wahlkind nur, wenn
    `wahlkindAlsKind` (Lesart, siehe Kopf). -/
def Bewerber.ersteGruppeMit (wahlkindAlsKind : Bool) (b : Bewerber) : Bool :=
  match b.beziehung with
  | .ehegatte | .kind | .enkel => true
  | .wahlkind => wahlkindAlsKind
  | .verwandter | .mitwirkender => false

/-- Die erste Gruppe nach der Lesart des Modells: Wahlkinder wie Kinder (siehe Kopf; die andere Lesart: `ersteGruppeMit false`). -/
def Bewerber.ersteGruppe (b : Bewerber) : Bool := b.ersteGruppeMit true

/-- § 15 Abs 1 Satz 3 mit RS0126069: Rang beim Eintritt. Ehegatte und Kinder haben den Vorzug vor den anderen
    Eintrittsberechtigten (2 vor 0); innerhalb jeder der beiden Gruppen gehen die vor, die den Kleingarten bewirtschaftet haben
    (je 1 mehr). RS0126069: »Auch innerhalb der ersten Gruppe der potentiell Eintrittsberechtigten gehen Personen (Ehegatte, Kinder),
    die den Kleingarten in den letzten fünf Jahren maßgeblich bewirtschaftet haben, den übrigen vor.«
    @key 10011324/p15/abs1/satz3, 10011324/p15/abs1/satz4 -/
def Bewerber.rangMit (wahlkindAlsKind : Bool) (b : Bewerber) : Nat :=
  (if b.ersteGruppeMit wahlkindAlsKind then 2 else 0) + (if b.hatBewirtschaftet then 1 else 0)

/-- Der Rang nach der Lesart des Modells (Wahlkinder wie Kinder). -/
def Bewerber.rang (b : Bewerber) : Nat := b.rangMit true

/-- Die Bewerber mit dem höchsten Rang unter der Lesart `wahlkindAlsKind`. -/
def inBetrachtMit (wahlkindAlsKind : Bool) (bs : List Bewerber) : List Bewerber :=
  bs.filter (fun b => bs.all (fun c => c.rangMit wahlkindAlsKind ≤ b.rangMit wahlkindAlsKind))

/-- **Die Lesarten zum Wahlkind unterscheiden sich** (§ 15 Abs 1 Satz 1 nennt Wahlkinder, Satz 3 beim Vorzug nur ‚die Kinder‘): Bewerben sich
    ein Wahlkind, das den Garten nicht bewirtschaftet hat, und ein Mitwirkender, der es getan hat, kommt mit Gleichstellung nur das
    Wahlkind in Betracht, ohne sie nur der Mitwirkende. -/
theorem wahlkind_lesarten :
    inBetrachtMit true [⟨.wahlkind, false⟩, ⟨.mitwirkender, true⟩] = [⟨.wahlkind, false⟩] ∧
    inBetrachtMit false [⟨.wahlkind, false⟩, ⟨.mitwirkender, true⟩] = [⟨.mitwirkender, true⟩] := by
  decide

/-- § 15 Abs 1: Die Bewerber, die nach den Vorrangregeln in Betracht kommen: die mit dem höchsten Rang. Unter ihnen
    entscheidet der Generalpächter nach seiner Wahl (nicht modelliert). -/
def inBetracht (bs : List Bewerber) : List Bewerber :=
  bs.filter (fun b => bs.all (fun c => c.rang ≤ b.rang))

/-- Kein Bewerber, der in Betracht kommt, hat einen niedrigeren Rang als irgendein anderer Bewerber. -/
theorem inBetracht_maximal (bs : List Bewerber) (b : Bewerber) (hb : b ∈ inBetracht bs) (c : Bewerber) (hc : c ∈ bs) :
    c.rang ≤ b.rang := by
  unfold inBetracht at hb
  rw [List.mem_filter] at hb
  have := hb.2
  rw [List.all_eq_true] at this
  exact of_decide_eq_true (this c hc)

/-- Der Rang liegt in der ersten Gruppe bei mindestens 2, sonst bei höchstens 1. -/
theorem rang_gruppe (b : Bewerber) : (b.ersteGruppe = true ↔ 2 ≤ b.rang) := by
  unfold Bewerber.rang Bewerber.rangMit Bewerber.ersteGruppe
  cases b.ersteGruppeMit true <;> cases b.hatBewirtschaftet <;> simp

/-- **§ 15 Abs 1 Satz 3** (Vorrang, falls keine Einigung zustande kommt): Ist unter den Bewerbern ein Ehegatte oder ein Kind
    (mit Enkelkind und, nach der Lesart, Wahlkind), kommt kein Bewerber außerhalb dieser Gruppe in Betracht. Eine **Ordnungseigenschaft**:
    Sie hängt nur am Rangabstand der Gruppen (mindestens 2 gegen höchstens 1), nicht an den genauen Zahlen; jedes Gewicht der Gruppe ab 2 gibt
    dieselbe Ordnung (die Zahlen selbst binden `in_betracht_beispiele`). -/
theorem ehegatte_und_kinder_verdraengen_andere (bs : List Bewerber) (c : Bewerber) (hc : c ∈ bs)
    (hk : c.ersteGruppe = true) (b : Bewerber) (hb : b ∈ inBetracht bs) : b.ersteGruppe = true := by
  have h := inBetracht_maximal bs b hb c hc
  have hc2 := (rang_gruppe c).mp hk
  exact (rang_gruppe b).mpr (Nat.le_trans hc2 h)

/-- Anwendung von `ehegatte_und_kinder_verdraengen_andere`: Bewerben sich ein Mitwirkender, der bewirtschaftet hat, und ein
    Enkelkind, das es nicht getan hat, kommt nur jemand aus der ersten Gruppe in Betracht. -/
example (b : Bewerber) (hb : b ∈ inBetracht [⟨.mitwirkender, true⟩, ⟨.enkel, false⟩]) : b.ersteGruppe = true :=
  ehegatte_und_kinder_verdraengen_andere _ ⟨.enkel, false⟩ (by decide) rfl b hb

/-- **RS0126069** (Beispiele, Nicht-Leerheit): Ein Kind, das den Kleingarten bewirtschaftet hat, geht dem Ehegatten vor, der es
    nicht getan hat; ein Enkelkind gehört zur ersten Gruppe und geht dem Mitwirkenden vor; haben Ehegatte und Kind beide
    bewirtschaftet, kommen beide in Betracht; ohne Ehegatten und Kinder geht der Mitwirkende, der bewirtschaftet hat, dem
    Verwandten vor, der es nicht getan hat. -/
theorem in_betracht_beispiele :
    inBetracht [⟨.ehegatte, false⟩, ⟨.kind, true⟩] = [⟨.kind, true⟩] ∧
    inBetracht [⟨.enkel, false⟩, ⟨.mitwirkender, true⟩] = [⟨.enkel, false⟩] ∧
    inBetracht [⟨.ehegatte, true⟩, ⟨.kind, true⟩] = [⟨.ehegatte, true⟩, ⟨.kind, true⟩] ∧
    inBetracht [⟨.verwandter, false⟩, ⟨.mitwirkender, true⟩] = [⟨.mitwirkender, true⟩] := by
  decide

/-- § 15 Abs 3: Wer selbst oder dessen Ehegatte einen Kleingarten im selben Bundesland innehat (oder Eigentümer eines Kleingartens
    ist: „dies gilt auch für den Eigentümer eines Kleingartens“, Parameter `eigentuemer`), „kann in den Vertrag nur eintreten, wenn“
    er den bisherigen Kleingarten zuvor aufgegeben hat. `true` heißt nur: **Abs 3 steht dem Eintritt nicht entgegen** („nur …
    wenn“ ist eine notwendige Bedingung; ob der Eintritt gelingt, hängt von Abs 1 ab).
    @key 10011324/p15/abs3 -/
def eintrittNachAbs3NichtGesperrt (selbstOderEhegatteInhaber eigentuemer bisherigenAufgegeben : Bool) : Bool :=
  !(selbstOderEhegatteInhaber || eigentuemer) || bisherigenAufgegeben

/-- Beide Seiten: ohne Bestand nicht gesperrt; mit Bestand (Inhaber oder Eigentümer) nur nach Aufgabe nicht gesperrt. -/
theorem eintritt_abs3 :
    eintrittNachAbs3NichtGesperrt false false false = true ∧ eintrittNachAbs3NichtGesperrt true false false = false ∧
    eintrittNachAbs3NichtGesperrt true false true = true ∧ eintrittNachAbs3NichtGesperrt false true false = false := by
  decide

/-! ## Dienstverhältnis (§ 17) -/

/-- § 17 Satz 2 und 3: Das Pachtverhältnis erlischt mit Ende des Dienstverhältnisses, wenn dieses zwischen dem 1. April und dem
    30. November (beide Tage eingeschlossen) endet, erst am 30. November des laufenden Kalenderjahres.
    @key 10011324/p17/t1/satz2, 10011324/p17/t1/satz3 -/
def pachtendeNachDienstende (ende : Datum) : Datum :=
  if Datum.le ⟨ende.jahr, 4, 1⟩ ende && Datum.le ende ⟨ende.jahr, 11, 30⟩ then ⟨ende.jahr, 11, 30⟩ else ende

/-- Das Pachtverhältnis erlischt nie vor dem Ende des Dienstverhältnisses. -/
theorem pachtende_nicht_frueher (ende : Datum) : Datum.le ende (pachtendeNachDienstende ende) = true := by
  unfold pachtendeNachDienstende
  split
  · rename_i h
    simp only [Bool.and_eq_true] at h
    exact h.2
  · simp [Datum.le]

/-- **§ 17, beide Seiten der Grenzen:** Dienstende am 31. März → Pachtende am 31. März; am 1. April → 30. November; am
    30. November → 30. November; am 1. Dezember → 1. Dezember. -/
theorem pachtende_grenzen :
    pachtendeNachDienstende ⟨2027, 3, 31⟩ = ⟨2027, 3, 31⟩ ∧ pachtendeNachDienstende ⟨2027, 4, 1⟩ = ⟨2027, 11, 30⟩ ∧
    pachtendeNachDienstende ⟨2027, 11, 30⟩ = ⟨2027, 11, 30⟩ ∧ pachtendeNachDienstende ⟨2027, 12, 1⟩ = ⟨2027, 12, 1⟩ := by
  decide

end AustrianLawLean.KlGG.Kuendigung
