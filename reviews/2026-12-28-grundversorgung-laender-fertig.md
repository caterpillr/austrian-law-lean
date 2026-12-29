# Review: Grundversorgung der Länder (sieben Landesgesetze)

Zwei unabhängige Prüfungen durch je einen zweiten Agenten (erst Gesetzestext, dann Modell), am Ende die Erledigung.

## Teil A: Burgenland, Kärnten, Niederösterreich, Oberösterreich


Geprüft: `AustrianLawLean/{BgldLBetrG,KGrvG,NOeGrvG,OOeGrvG}/Gesetz.lean` gegen den geltenden Gesetzestext, die
Fassungslisten und die gespeicherten Rechtsprechungstreffer. Nicht gebaut, keine neuen RIS-Abfragen.
Schwere: 1 falsches Ergebnis, 2 irreführende Aussage oder Lücke, 3 Kleinigkeit.

### Schwere 1

### 1. (1) BgldLBetrG, `rechtsvertretungVoraussetzungen`: Personenkreis fehlt
- **Text § 11a Abs 1:** „Im Falle eines Rechtmittels gegen Bescheide nach diesem Gesetz kann von Fremden gemäß § 2 Abs. 1 Z 1, eine
  unentgeltliche Rechtsberatung und Rechtsvertretung … in Anspruch genommen werden, wenn …“
- **Modell:** prüft nur Mittellosigkeit, Aussichtslosigkeit und ‚vorgesehen‘. Weder die Gruppe Z 1 noch das Rechtsmittel gegen
  einen Bescheid ist Eingabe. Auch Kopf und Docstring nennen beides nicht.
- **Beispiel:** Eine Asylberechtigte oder eine Person nach Z 3 erhält `ja` (`heute true nein true`).
- **Fix:** Eingaben für Z 1 und Rechtsmittel gegen Bescheid, sonst `nein`. Das Kopfzitat entsprechend ergänzen. Ebenso Abs 2
  nennen oder als nicht modelliert führen.

### 2. (1) BgldLBetrG, `anspruch`: § 3 Abs 3 fehlt ganz
- **Text § 3 Abs 3:** „Die Grundversorgung ist nur Personen zu gewähren, deren regelmäßige Anwesenheit an der bekannten
  Aufenthaltsadresse glaubhaft gegeben ist oder welche die Änderung der Aufenthaltsadresse bekannt geben.“
- **Modell:** Keine Eingabe, keine Annahme, nicht unter ‚Nicht modelliert‘.
- **Beispiel:** Wer an der Adresse nicht glaubhaft anwesend ist und keine Änderung meldet, erhält `ja`.
- **Fix:** Feld (Wertung oder zwei Tatsachen) als notwendige Bedingung aufnehmen.

### 3. (1) BgldLBetrG, `abwesenheitBefugnis` / `mehr_als_drei_tage`: zweiter Fall der Z 5 fehlt
- **Text § 5a Abs 1 Z 5:** „mehr als drei Tage nicht in dem … zugewiesenen Quartier aufhältig sind **oder sich dort nicht
  regelmäßig aufhalten**“.
- **Modell:** entscheidet nur nach Tagen und gibt sonst `nein`.
- **Beispiel:** Wer regelmäßig nur fallweise, nie länger als zwei Tage am Stück fehlt: `abwesenheitBefugnis heute 2 = nein`,
  obwohl der zweite Fall greifen kann. Der Befund ‚Die Befugnis … entsteht erst beim vierten Tag‘ ist damit falsch.
- **Fix:** Wertung ‚nicht regelmäßig aufhältig‘ mit `oder` verknüpfen; Befund auf den ersten Fall beschränken. Außerdem nennen,
  dass `ja` nur den Grund meint: Parteiengehör (Abs 1) und Verhältnismäßigkeit, Notversorgung (Abs 5) sind nicht geprüft und
  fehlen auch unter ‚Nicht modelliert‘.

### 4. (1) NOeGrvG, `bescheidVorgeschrieben`: Bescheid über Leistungen nur für Asylwerber
- **Text § 17 Abs 2 Z 1:** Bescheid, „wenn Personen gemäß § 4 Abs. 2 Z 1 folgende Leistungen verweigert, … eingestellt oder
  eingeschränkt werden“. Sonst gilt Abs 1 (Privatwirtschaftsverwaltung).
- **Modell:** kennt keine Schutzgruppe; `bescheidVorgeschrieben heute .leistung = ja` für alle. Das Kopfzitat zu § 17 lässt die
  Einschränkung auf Z 1 ebenfalls weg und ist damit sachlich falsch.
- **Beispiel:** Einschränkung der Verpflegung bei einer subsidiär schutzberechtigten Person: richtig `nein`.
- **Fix:** `schutz` als Eingabe; bei `.leistung` nur `.asylverfahren`. Kopf und Doc-Kommentar berichtigen.

### 5. (1) NOeGrvG, `Verhalten` / `befugnisAusloeser`: § 8 Abs 1 Z 2 nur zur Hälfte
- **Text:** „… einen neuerlichen Antrag … gestellt hat **oder ein Asylantrag wegen entschiedener Sache zurückgewiesen wurde**“.
- **Modell:** nur `zweitantragSechsMonate`.
- **Beispiel:** Antrag acht Monate nach Abschluss, wegen entschiedener Sache zurückgewiesen, sonst nichts: `nein`.
- **Fix:** eigenes Feld, mit `oder` in Z 2.

### 6. (1) KGrvG, `anspruch` / `zulassungAusschluss`: Aufnahme nach Abs 5a läuft oft ins Leere
- **Text § 2 Abs 5 Z 2 und Abs 5a:** Z 2 schließt auch aus, wer ohne Zuweisung durch den Bund beantragt. Abs 5a erlaubt die
  Aufnahme von Asylwerbern im Zulassungsverfahren „im Einvernehmen mit dem Bund“.
- **Modell:** `aufnahme` hebt nur den Ausschluss ‚Zulassungsverfahren‘ auf, nicht `ohneZuweisung`. Eine Zuweisung durch den Bund
  gibt es im Zulassungsverfahren regelmäßig noch nicht. Ob Abs 5a auch diesen Ausschluss verdrängt, sagt der Text nicht
  ausdrücklich; das Modell entscheidet es unmarkiert mit `nein`.
- **Beispiel:** `zulassungsverfahren := true, ohneZuweisung := true, aufnahme := ja` ergibt `nein`.
- **Fix:** Bei lit a, Zulassungsverfahren und `aufnahme = ja` auch `ohneZuweisung` überwinden, oder dort `offen` und als Lesart
  nennen.

### Schwere 2

### 7. (2) KGrvG, `anspruch`: `offen`, obwohl `nein` feststeht
Der Zweig `else if f.ausgereist then offen` steht vor den Wertungen. Mit `ausgereist`, Rücknahmepflicht und
`hilfsbeduerftig := nein` (oder `unterstuetzungswuerdig := nein`, oder Zulassungsverfahren ohne Aufnahme) kommt `offen`.
Fix: `und offen (…Wertungen…)`, dann gewinnt das feststehende `nein`.

### 8. (2) NOeGrvG, `anspruch`, Ermessensgruppe: ebenso
`.ermessensgruppe` gibt `offen`, ohne `hilfsbeduerftig` oder `verweigerungsgrund` zu lesen. § 4 Abs 3 verlangt, dass der
Lebensbedarf „nicht anderweitig gesichert ist“; mit `hilfsbeduerftig := nein` muss `nein` herauskommen. Fix: `und offen (…)`.

### 9. (2) NOeGrvG, `verjaehrt`: Unterbrechung macht auch Unverjährtes `offen`
§ 14 Abs 1. `verjaehrt ⟨2025,6,1⟩ ⟨2026,1,1⟩ true = offen`, obwohl eine Unterbrechung die Frist nie verkürzt. Fix: vor Ablauf
der drei Jahre `nein`, `offen` erst danach.

### 10. (2) BgldLBetrG, `einstellungPflicht`: § 5a Abs 6 letzter Satz fehlt
„Abs. 5 gilt sinngemäß“: Verhältnismäßigkeit, medizinische Notversorgung, würdiger Lebensstandard. Das Modell gibt nach zwei
Verweigerungen unbedingt `ja`; das Kopfzitat bricht vor diesem Satz ab. Fix: Eingabe (Wertung) oder ausdrückliche Annahme.

### 11. (2) NOeGrvG, `kuerzungFaellig`: Verweis auf § 9 fehlt
§ 7a Abs 4 letzter Satz: „§ 9 gilt sinngemäß.“ (Verhältnismäßigkeit, besonders Hilfsbedürftige, Notversorgung). Nicht Eingabe,
nicht Annahme, im Kopfzitat weggelassen. Fix wie bei 10.

### 12. (2) NOeGrvG, `anspruch`: `ja` trotz Haft und ohne Antrag
§ 10 („ruhen während einer Haft“) und § 16 Abs 1 („werden nur auf Antrag gewährt“) sind keine Eingaben. Bgld und Kärnten
führen das Ruhen als `nein`. § 10 steht zwar unter ‚Nicht modelliert‘, § 16 nirgends; der Docstring verspricht den Anspruch
‚am Tag‘. Fix: Felder `inHaft` und `antrag`, mindestens Annahme im Docstring.

### 13. (2) NOeGrvG, `anspruch`, Lesart zu § 3 Abs 1 Z 3
Dass jeder Grund des § 8 (auch eine Befugnis, „können“) den Anspruch ausschließt, steht nur im Befund. Der Docstring nennt die
Lesart nicht, kein Satz zeigt den Unterschied, und § 9 (verhältnismäßig) wird nicht erwähnt. Beispiel: eine einmal nicht
befolgte Auflage in der Unterkunft führt auf `nein`. Fix: Lesart im Docstring mit Gegenlesart, oder `verweigerungsgrund`
ausdrücklich als ‚Grund, der nach Ermessen und § 9 tatsächlich zur Verweigerung führt‘ beschreiben.

### 14. (2) NOeGrvG, `krankheitUntersuchung`: § 8 Abs 1 Z 10 verkürzt
Text: Untersuchungspflichten nicht nachkommt „**bzw. den medizinischen Heilungsverlauf durch ihr Verhalten gefährdet**“. Feld
und Kommentar kennen nur die verweigerte Untersuchung (und sagen ‚Gesundheit anderer‘ statt ‚öffentliche Gesundheit‘). Wer den
Heilungsverlauf gefährdet, wird mit `false` eingegeben und erhält `nein`. Fix: Kommentar ergänzen oder zweites Feld.

### 15. (2) KGrvG, `ohne_ermahnung_kein_integrationsgrund`: der Satz prüft das Modell nicht
Er beweist nur `und (ofBool v.ermahnt) v.integrationVerweigert = nein` bei `ermahnt = false`, also eine Eigenschaft von `und`.
Er bliebe wahr, wenn `ausloeser` die Ermahnung gar nicht läse. Name, Docstring und Befund behaupten mehr. Fix: Satz über
`ausloeser` bzw. `massnahmeGeboten` (ruhiger Fall mit `integrationVerweigert := ja`, `ermahnt` falsch und wahr).

### 16. (2) KGrvG, `massnahmeGeboten` / `notversorgung_schuetzt`
§ 5a Abs 2 begrenzt den Umfang („darf die medizinische Notversorgung … nicht gefährdet werden“). Das Modell folgert, dass dann
gar keine Maßnahme geboten ist. Eine Einschränkung, die die Notversorgung wahrt, bleibt nach Abs 1 Pflicht. Fix: Feld als
‚die geplante Maßnahme würde … gefährden‘ beschreiben und das im Satz und Befund so sagen, oder Ergebnis `offen`.

### 17. (2) KGrvG: Übergangsregel LGBl. Nr. 32/2026 fehlt
Art II Abs 2: Wer beim Inkrafttreten Leistungen erhält, bekommt die Erklärung binnen sechs Monaten vorgelegt; bis zum
erstmaligen Angebot ist „nicht von einer fehlenden Bereitschaft“ auszugehen. Das betrifft `integrationVerweigert` (Z 7) genau
ab `stand5a`. Weder Eingabe noch ‚Nicht modelliert‘; ‚Geltungsbeginn‘ nennt nur die Übergangsregel von 2010.

### 18. (2) BgldLBetrG, Befund ‚Ruhen und Ausreise‘
„Ob sie nach der Rückkehr wieder zusteht, ist neu zu prüfen“ gilt nach § 2 Abs 3 nur, „Soweit Österreich zur Rücknahme
verpflichtet ist“. Die Bedingung fehlt im Befund (und der Satz im Kopfzitat).

### 19. (2) OOeGrvG, Befund ‚Keine Ausschlüsse im Landesgesetz‘
§ 3 Abs 2 Z 2 (keine Zuweisung an Oberösterreich) und Z 11 (Dritter zu gleichartigen Leistungen verpflichtet) sind
Verweigerungsgründe im Landesgesetz. Gemeint ist: keine zwingenden Ausschlüsse; so formulieren und die beiden Gründe nennen.

### Schwere 3

20. (3) KGrvG, `anspruch`: gibt für lit b bis f `ja` (§ 2 Abs 1 „Anspruch“), während § 9 Abs 2 den Rechtsanspruch auf lit a
    beschränkt. Der Unterschied zwischen `anspruch` und `rechtsanspruch` sollte im Kopf stehen.
21. (3) Modultabellen: KGrvG nennt § 3 Abs 3a (keine Deklaration dazu); OOeGrvG nennt § 7 Abs 2, der ausdrücklich nicht
    modelliert ist.
22. (3) KGrvG, Befund ‚Ausschluss geht vor‘ nennt auch die Zuweisung; `ausschluss_geht_vor` beweist nur die Unterbringung beim
    Bund oder in einem anderen Land. NOeGrvG: ‚Fehlen Wohnsitz oder Voraussetzungen‘, `abs3_pflicht` beweist nur den Wohnsitz.
23. (3) KGrvG, `betreuungAnders`: Docstring ohne „tatsächlich untergebracht sind **und dort versorgt werden**“.
24. (3) NOeGrvG, § 4 Abs 2 Z 1: Kopfzitat endet nach „bis zum rechtskräftigen Abschluss“ ohne Auslassungszeichen; es fehlt „zur
    Einstellung oder zur Gegenstandslosigkeit des Asylverfahrens“, ebenso im Docstring `Schutz.asylverfahren`.
25. (3) BgldLBetrG, Docstring `Schutzgrund.nichtAbschiebbar` verweist auf ein Feld `Fall.nichtAbschiebbar`, das es nicht gibt.
26. (3) OOeGrvG, ‚Rechtsprechung‘: nennt nur „VwGH und VfGH keine Treffer“, obwohl auch das LVwG null Treffer hatte; so liest es
    sich, als gäbe es LVwG-Treffer. NOeGrvG: nicht gesagt, dass von 87 LVwG-Treffern nur zehn gelesen wurden.
27. (3) OOeGrvG, `rechtsberatungAnspruch`: § 6 zweiter Satz („§ 4 ist nicht anzuwenden“ beim Massenzustrom) fehlt als Ausnahme
    und im Kopfzitat zu § 6.
28. (3) OOeGrvG, Befund „Ob die Hilfe einklagbar ist, regelt das Gesetz nicht“: § 4 sieht für Asylwerber Bescheid und Beschwerde
    bei Verweigerung, Einschränkung und Entzug vor. Das sollte dort stehen.
29. (3) BgldLBetrG, `einbehaltHoechstens`: setzt eine Rückerstattungsschuld nach § 5 Abs 1 voraus und ist durch deren Höhe
    begrenzt; beides steht nicht im Docstring.
30. (3) NOeGrvG, `kuerzungFaellig`: `.asylberechtigt 12` kann `ja` ergeben, obwohl die Person nach § 4 Abs 2 Z 6 nicht mehr zur
    Zielgruppe gehört.
31. (3) BgldLBetrG, Docstring `vier_monate_grenze`: gemeint sind drei bzw. vier **vollendete** Monate; ‚im vierten nicht mehr‘
    ist falsch (im vierten laufenden Monat besteht der Schutz noch).

### Geprüft und ohne Befund

- Geltungsbeginne aller Stichtage gegen die Fassungslisten.
- Kopfzitate „…“ aller vier Module: wortgleich im geltenden Text (Teilstücke an Auslassungen); inhaltliche Kürzungen siehe 4,
  10, 11, 24.
- Bgld: § 2 Abs 4 und Abs 5 Z 1 bis 4 (Ausnahme VertriebenenVO nur bei Z 3; Z 4 nur bei Feststellung der Schuld),
  Vier-Monats-Grenze, § 4 Abs 1 Z 3, 20-%-Grenze, § 11 Abs 3 und 4 mit `offen` beim Schweigen; RS 2008/10/0001 Zitat und
  Zuordnung, Zahl der VwGH-Treffer.
- Kärnten: Gruppen lit a bis f, Abs 5 Z 1 und 2, Abs 6 (Richtung und `offen` bei Rücknahmepflicht), Abwesenheit ab Tag 4,
  Z 3 mit Ausnahme Zulassung, § 9 Abs 2 und 3.
- NÖ: Fremdenbegriff, § 3 Abs 2 Z 4 (lit a oder lit b, anders als Bgld), § 4 Abs 1 Satz 2 mit Ausnahme Mindestsicherung,
  § 8 Abs 3, drei Monate plus je einen, § 12 ohne Verschulden (LVwG-Rechtssatz wörtlich und richtig zugeordnet),
  Verjährungsgrenze 31. 12. des dritten Folgejahres, Anzeige Tag 14/15, VwGH Ra 2017/10/0134.
- OÖ: Hauptwohnsitz und Aufenthalt zugleich, Ausnahme Aufenthalt außerhalb, § 3 Abs 2a nur nach Ermahnung, § 4 Abs 2 und 4,
  § 5 Abs 2, § 7 Abs 1 samt Ausnahmen.

## Teil B: Salzburg, Steiermark, Tirol, Fragen


Schweregrad: 1 = falsches Ergebnis, 2 = irreführende Aussage, 3 = klein.

### Befunde

### 1 (Schweregrad 1): Tirol, Vermutung der Notlage nur bei lit e statt für alle Gruppen
- **Datei/Deklaration:** `TirGrvG/Gesetz.lean`: `notlageWert`, `notlageVermutung`, Feld `gegenbeweis`, Kopf (Zitat zu § 4, Befund „Vermutete Notlage“).
- **Norm:** § 4 letzter Satz: „Das Vorliegen einer Notlage wird bei diesen Personen bis zum Beweis des Gegenteils vermutet.“ Der Satz steht nicht in lit e, sondern als Schlussteil nach der Aufzählung a bis e (in der strukturierten RIS-Fassung als eigener Schlussteil ausgezeichnet). „diese Personen“ sind also alle Anspruchsberechtigten.
- **Modell:** Vermutung nur bei `abgeschlossenSchutz`; bei lit a bis d entscheidet `notlage`, der Gegenbeweis wird ignoriert.
- **Beispiel:** Asylwerber (lit c), `notlage := offen`, `gegenbeweis := nein`: Modell `offen`, Gesetz: Notlage vermutet, `ja`. Umgekehrt `notlage := ja`, `gegenbeweis := ja`: Modell `ja`, Gesetz `nein`.
- **Vorschlag:** `notlageWert` für alle Gruppen über die Vermutung führen. Kopf, Befund, Doc-Kommentare und die Beispiele anpassen (auch `beispielAsylwerber`).

### 2 (Schweregrad 1): Tirol, nicht genutzte Unterkunft erst nach mehr als drei Tagen
- **Datei/Deklaration:** `TirGrvG/Gesetz.lean`: `Fall.abwesendTage`, `keineNotlageAusschluss`.
- **Norm:** § 2 Abs 10: Keine Notlage, wenn der Fremde „eine geeignete organisierte oder individuelle Unterkunft nicht in Anspruch nimmt oder die organisierte oder individuelle Unterkunft unbegründet oder ohne begründete Abmeldung für mehr als drei Tage verlässt.“
- **Modell:** Beide Tatbestände hängen an einem Tagezähler mit der Schwelle `> 3`. Die Drei-Tage-Grenze gilt nur für das Verlassen. Der Feldkommentar schreibt außerdem „unbegründet und ohne Abmeldung“ statt „oder“.
- **Beispiel:** Eine geeignete Unterkunft wird gar nicht bezogen (Tag 1): Modell Notlage wie im Fall (`ja`), Gesetz: keine Notlage.
- **Vorschlag:** eigenes Feld `unterkunftNichtInAnspruchGenommen` (ohne Frist). `abwesendTage` nur für das Verlassen; Feldkommentar berichtigen.

### 3 (Schweregrad 2): Modultabellen nennen Bestimmungen, die nicht modelliert sind
- **Datei:** `SbgGrvG/Gesetz.lean` und `StmkGrvG/Gesetz.lean`, Zeile `-- Modultabelle:`.
- **Salzburg:** genannt sind § 6 Abs 4, § 9 Abs 1 und § 10. Keine Definition setzt sie um, und „Nicht modelliert“ sagt bei § 9 Abs 1 und 2 sowie § 10 das Gegenteil. Von § 9 Abs 3 ist nur der Anhörungssatz umgesetzt.
- **Folge bei § 10:** „Für die Dauer einer Anhaltung ruht die Grundversorgung.“ `anspruch` hat kein Feld dafür und liefert für eine angehaltene Person `ja`. Die Module Burgenland, Kärnten und Tirol liefern `nein`.
- **Steiermark:** genannt ist § 6 Abs 8. Es gibt keine Definition dazu; „Nicht modelliert“ nennt §§ 4 bis 6.
- **Vorschlag:** Zeilen berichtigen oder die Bestimmungen umsetzen (in Salzburg mindestens das Ruhen als Eingabe). Danach die Modultabelle neu erzeugen.

### 4 (Schweregrad 2): Steiermark, Übergangsrecht im Doc-Kommentar behauptet, im Code nicht vorhanden
- **Datei/Deklaration:** `StmkGrvG/Gesetz.lean`: `massnahmeGeboten` (ebenso `einstellungPflicht`, `abwesenheitAusloeser`).
- **Norm:** § 24 Abs 3: In Beschwerdeverfahren über vor der Novelle erlassene Entscheidungen „ist § 7 Abs. 1 in der Fassung LGBl. Nr. 68/2025 weiterhin anwendbar“.
- **Modell:** Der Doc-Kommentar sagt, diese Fälle folgten § 24 (`offen`). Die Funktion hat keinen Parameter dafür und prüft nur den Stichtag.
- **Beispiel:** Beschwerde am 28. Dezember 2026 gegen eine Einschränkung vom Mai 2026: Das Modell antwortet nach neuem § 7 mit `ja` oder `nein`.
- **Vorschlag:** Parameter „Entscheidung vor dem 12. Juni 2026“ mit Ergebnis `offen`, oder den Satz im Doc-Kommentar streichen und die Abgrenzung im Kopf nennen.

### 5 (Schweregrad 2): Steiermark, fehlende Anhörung ergibt „Maßnahme nicht geboten“
- **Datei/Deklaration:** `StmkGrvG/Gesetz.lean`: `massnahmeGeboten`.
- **Norm:** § 7 Abs 1 „sind einzustellen oder einzuschränken“; Abs 3: „Der Entscheidung hat eine Anhörung … voranzugehen“.
- **Modell:** `massnahmeGeboten heute false ja ja = nein`. Die noch ausstehende Anhörung beseitigt aber nicht die Pflicht; sie ist vor der Entscheidung nachzuholen.
- **Vorschlag:** Die Funktion als „darf jetzt verfügt werden“ benennen und dokumentieren, oder Gebotensein (Auslöser, Verhältnismäßigkeit) und Verfahrensvoraussetzung trennen.

### 6 (Schweregrad 2): Salzburg, „soweit“ als vollständiger Ausschluss
- **Datei/Deklaration:** `SbgGrvG/Gesetz.lean`: `schutzFeststehend` (`.fluechtling`), Satz `fluechtling_nur_ohne_sozialunterstuetzung`, Befund.
- **Norm:** § 5 Abs 3 Z 5: „soweit sie keine Sozialunterstützungsleistungen … in Anspruch nehmen“.
- **Modell:** Jeder Bezug ergibt „nicht schutzbedürftig“ und damit `nein`. „soweit“ lässt auch die Lesart zu, dass nur der durch Sozialunterstützung gedeckte Teil entfällt. Diese Lesart wird nicht genannt.
- **Beispiel:** Sozialunterstützung nur für einen Teil des Bedarfs: Modell `nein`.
- **Vorschlag:** Teilbezug als eigener Fall mit `offen`, oder die Lesart ausdrücklich nennen.

### 7 (Schweregrad 2): Frage Niederösterreich, unbedingtes „Nein“ zur Kürzung
- **Deklaration:** `frage_noe_kuerzung`.
- **Norm:** § 7a Abs 5: keine schuldhafte Verletzung nur bei Hinderung „aufgrund der nachstehenden Umstände“ (Z 1 bis 6).
- **Modell:** Die Frage sagt nur „nachweislich gehindert“, ohne Grund. Die Antwort „Nein“ setzt `gehindert := true`, das einen Grund nach Abs 5 voraussetzt.
- **Beispiel:** nachweislich durch einen Spitalsaufenthalt gehindert (nicht in Z 1 bis 6, sofern keine Invalidität): Das Verschulden ist zu prüfen, die Antwort ist nicht schon „Nein“.
- **Vorschlag:** In die Frage einen Grund des Abs 5 aufnehmen (etwa Betreuung eines Kindes unter drei Jahren ohne Betreuungsmöglichkeit).

### 8 (Schweregrad 2): Frage Burgenland, „Ja“ ohne wesentliche Voraussetzungen
- **Deklaration:** `frage_bgld_asylwerber`.
- **Norm:** § 2 Abs 5 Z 3 (kein Anspruch, wenn ohne vorgenommene oder abgewartete Zuweisung beantragt); § 3 Abs 3 („nur Personen zu gewähren, deren regelmäßige Anwesenheit an der bekannten Aufenthaltsadresse glaubhaft gegeben ist oder welche die Änderung der Aufenthaltsadresse bekannt geben“).
- **Modell/Antwort:** Als Annahmen sind nur „keine Zuweisung in ein anderes Land und keine Unterbringung beim Bund“ genannt. Die abgewartete Zuweisung fehlt in der Antwort. § 3 Abs 3 fehlt in der Antwort und im `Fall` des Burgenland-Moduls.
- **Vorschlag:** beide Voraussetzungen in der Antwort nennen; § 3 Abs 3 im Modul als Eingabe führen.

### 9 (Schweregrad 2): Befundseite, „Einschränkung … aus sieben Landesgesetzen“
- **Datei:** `site/befunde.md`, Eintrag „Grundversorgung: sieben Länder, sieben Regeln“.
- **Modell:** Die Einschränkung ist in Salzburg (§ 9 Abs 1 und 2) und Tirol (§ 6) ausdrücklich nicht modelliert.
- **Vorschlag:** „Einschränkung“ auf die Länder begrenzen, in denen sie modelliert ist.

### 10 (Schweregrad 3): Tirol, Befund und Modultabelle
- Der Befund „Keine Notlage (`ausschluss_geht_vor`)“ zählt vier Gründe auf; der Satz beweist nur die Unterbringung beim Bund oder in einem anderen Land. Vorschlag: Befund eingrenzen oder die übrigen Gründe beweisen.
- Die Modultabelle nennt „§ 4 lit b bis e“ (lit a ist auch modelliert) und § 2 Abs 2 und 7 (nur zitiert).

### 11 (Schweregrad 3): Fragen Oberösterreich und Steiermark ohne Vorbehalt
- `frage_ooe_pflicht`: „Ja“ ohne Hinweis, dass Leistungen nach § 3 Abs 2 verweigert, eingeschränkt oder entzogen werden können und nach Abs 2a teils müssen.
- `frage_stmk_hilfstaetigkeit`: „Ja“ ohne § 7 Abs 3 (Verhältnismäßigkeit, Anhörung). Die Nachbarfrage zur Abwesenheit nennt beides.

### 12 (Schweregrad 3): Steiermark, Zählung der vier Monate im Doc-Kommentar
- `fluechtling_vier_monate`: „gilt im dritten vollendeten Monat, im vierten nicht mehr“ liest sich, als ende der Schutz im vierten Monat. Gemeint ist: nach drei vollendeten Monaten ja, nach vier vollendeten nein.

### 13 (Schweregrad 3): Steiermark, Abwesenheit
- `abwesenheitAusloeser` hat keine Eingabe für die begründete Abmeldung; 25 Stunden mit begründeter Abmeldung ergeben `ja`, wenn man die Zahl wörtlich nimmt.
- Ganze Stunden sind zu grob: 24 Stunden 30 Minuten sind „länger als 24 Stunden“.
- Vorschlag: Eingabe ergänzen und in Minuten rechnen, oder beides als Annahme nennen.

### 14 (Schweregrad 3): Salzburg, Wertungen und Tatsachen vermischt
- § 15a Abs 2 Z 2 verlangt die Auffassung der betrauten Stelle und die schriftliche Dokumentation. `keineAussicht` fasst beides zusammen; die Dokumentation ist eine eigene Tatsache.
- § 5 Abs 3 Z 4 „allein selbst zu vertreten“ ist eine rechtliche Würdigung, im Modell aber `Bool` (`selbstVerhindert`). Vorschlag: `Wertung`.

### 15 (Schweregrad 3): Salzburg, Kopf und Stichtag
- Der Kopf schreibt „zuletzt geändert durch LGBl. Nr. 138/2026; Fassung vom 1. September 2025 laut RIS-Kopf“. Der RIS-Kopf (§ 0) nennt selbst „zuletzt geändert durch LGBl Nr 76/2025“. Vorschlag: sagen, dass der Kopf die Novelle 138/2026 noch nicht nennt.
- § 24 Abs 12 nennt von § 11 nur Abs 1. `nachsichtMoeglich` (§ 11 Abs 3) ist vor dem 23. Dezember 2026 dennoch `offen`, und der Kopf führt § 11 pauschal als neu gefasst. Vorschlag: Wortlaut der früheren Fassung von Abs 3 vergleichen und den Stichtag gegebenenfalls zurücksetzen.

### 16 (Schweregrad 3): Mutmaßliche Textfehler nicht festgehalten
- Salzburg § 20 Abs 1 Z 1: „§ 16 Z 2“; § 16 hat Absätze, keine Ziffern (gemeint wohl Abs 2 und 4).
- Steiermark § 7 Abs 1 Z 14: „Hilfstätigkeiten gemäß § 6 Abs. 6“; die Pflicht steht in § 6 Abs 8, Abs 6 regelt Kostenhöchstsätze.
- Tirol § 2 Abs 6: „§ 5 Abs. 1 lit. …“; § 5 hat keine Absätze.
- Vorschlag: nach Prüfung der Fassungsgeschichte als Fehler erfassen.

### 17 (Schweregrad 3): Steiermark, Zusammenfassung zu § 13 Abs 3
- Der Kopf nennt Bescheide nur bei Verweigerung oder Einstellung. Der Text nennt auch nicht vollen Umfang, Auflagen, Bedingungen, Anordnungen und Einschränkung sowie alle Fälle des § 11.

### Geprüft und in Ordnung

- **Stichtage:** Salzburg 23. Dezember 2026, Steiermark 12. Juni 2026, Tirol 8. August 2026 und 1. März 2006 passen zur Fassungsliste (Steiermark auch zu § 25a Abs 4).
- **Salzburg:** Zielgruppe § 5 Abs 1 bis 3 (Ausschlüsse Z 1 bis 4, Verpflichtung eines anderen, Gruppen Z 1 bis 7, Vier-Monats-Grenze, Existenzmittel-Ausnahme), § 11 Abs 3 (und/oder), § 15 Z 1 (zwei Wochen), § 15a Abs 2 Z 1.
- **Steiermark:** § 3 Abs 1 und 2 (Z 4 lit a und b als Alternativen, nur für lit c), § 2 Z 4 Gruppen, § 7 Abs 2 (Z 5, Z 12, zweimalige Verweigerung), § 8 (mindestens 24 Stunden), § 11 Abs 2 (fünf Jahre, Jahresgrenze), § 14 Abs 1, § 15 (drei Werktage).
- **Tirol:** § 2 Abs 3, 8 und 9, § 2 Abs 5 und 6 (Rechtsanspruch c bis e), § 10 Abs 1 und 3, § 12 Abs 1, § 21 Abs 2, § 21a Abs 1 und 3.
- **Fragen:** Burgenland EU, beide Kärnten-Fragen, Niederösterreich EU/EWR, Oberösterreich Sozialhilfe, beide Salzburg-Fragen, Steiermark Abwesenheit und beide Tirol-Fragen stimmen im Ergebnis mit dem Text.
- **Zitate und Satznamen** der drei Köpfe: Die Zitate stehen in den Texten (eine Abweichung nur in der Großschreibung), die genannten Sätze existieren.

**Nicht geprüft:** der Wortlaut früherer Fassungen (auch die Drei-Jahres-Frist in der alten Fassung von Steiermark § 11 Abs 2), Rechtsprechungstexte, Build. Die Module Burgenland, Kärnten, Niederösterreich und Oberösterreich nur so weit, wie die Fragen sie brauchen.

## Erledigung

| Fund | Erledigung |
|---|---|
| A1–A5 | behoben: Personenkreis und Bescheid bei § 11a; § 3 Abs 3 als Eingabe; zweiter Fall des § 5a Abs 1 Z 5; Bescheid nach § 17 Abs 2 Z 1 nur für Asylwerber; zurückgewiesener Antrag |
| A6 | behoben: ohne Zuweisung im Zulassungsverfahren mit Aufnahme ist das Ergebnis offen |
| A7–A9 | behoben: feststehendes Nein geht vor offen; Unterbrechung macht nur Abgelaufenes offen |
| A10–A14 | behoben: Verweise auf Abs 5 und § 9 als Eingaben, Antrag und Haft, Lesart im Docstring, Feldtext zu Z 10 |
| A15–A19 | behoben: Satz prüft jetzt `ausloeser`; Feldtext und Satz zur Notversorgung; Übergangsregel 2026, Befundtexte |
| A20–A26, A28–A29, A31 | behoben (Kopftexte, Docstrings, Modultabellen) |
| A27 | als nicht modelliert ausgewiesen |
| A30 | im Docstring als Grenze der Funktion genannt |
| B1 | behoben: die Vermutung des § 4 gilt für alle Gruppen (Schlussteil nach der Aufzählung) |
| B2 | behoben: eigene Eingabe für die nicht genutzte Unterkunft, Frist nur beim Verlassen |
| B3 | behoben: Modultabellen; Ruhen (§ 10) in Salzburg als Eingabe |
| B4–B6 | behoben: Parameter für alte Beschwerdeverfahren (offen); Funktion heißt `massnahmeZulaessig`; Teilbezug ergibt offen |
| B7–B9 | behoben: Frage mit Grund des § 7a Abs 5, Antworten ergänzt, Befundtext |
| B10–B13 | behoben (Befund und Modultabelle, Antworten, Docstring, Abwesenheit in Minuten mit Abmeldung) |
| B14 | Docstring: festgestellte Würdigung als Eingabe; die Dokumentation bleibt Teil der Wertung |
| B15 | Kopftext berichtigt; der Stichtag für § 11 Abs 3 bleibt vorsichtig beim 23. Dezember 2026 (davor offen) |
| B16 | nicht als Fehlerseite erfasst: Fassungsgeschichte nicht geprüft; keine Wirkung auf modellierte Ergebnisse |
| B17 | behoben („unter anderem“) |
