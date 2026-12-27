# Review vor dem PR: Abschussplan und Jagdverbote in Steiermark und Tirol (27. 12. 2026)

Geprüft: `StmkJagdG/Abschuss.lean`, `StmkJagdG/Verbote.lean`, `TirJagdG/Abschuss.lean`, `TirJagdG/Verbote.lean` und
`Fragen/JagdAbschuss.lean`. Klassen: 1 falsches Rechtsergebnis, 2 irreführend oder zu weit (auch Schweigen als Nein oder Ja), 3
Kleinigkeit. Normtext: RIS-Fassungen aus dem Zwischenspeicher und dem Volltext beider Gesetze (Stand 26. 12. 2026). Die frühere
Durchsicht (`reviews/2026-12-26-jagd-abschussplan-verbote.md`) wurde erst nach dem eigenen Durchgang gelesen; behobene Funde sind
hier nicht wiederholt. Die Ergebnisse sind aus dem Code abgelesen, nicht mit Lean ausgewertet. Judikatur wiederholt: VwGH zu Tir
§ 40 (ein Treffer, Wortlaut wie zitiert), VwGH zu Stmk § 56 (alle 44 Rechtssätze abgerufen, nach Stichwörtern gesichtet).

## Schritt 1 (nur Gesetzestext, Fragen und Signaturen)

Vier von fünf Rehböcken II: nicht eingehalten, außer Fallwild zählt mit (§ 56 Abs 4). Gams I: Höchstabschuss, nicht alle. Reh mit
1 500 J: erlaubt. Schwarzwild nachts: ja; Nachtzielgerät nur bei ausschließlicher Bejagung von Schwarzwild auf
landwirtschaftlichen Flächen gegen Wildschäden, mit Kurs und Zustimmung. Tirol, nicht erfüllte Vorjahre: Kürzung möglich, aber nur
bei weiblichen Stücken, Kälbern und Kitzen. Vorlage: 7. April 2026 (Dienstag). Mais für Wildschweine: verboten nach dem
Rechtssatz, Ausnahmen bei angezeigter Kirrung von Rot- und Rehwild und bei Auftrag nach § 52. Hase um 18:15: außerhalb der
Nachtzeit. Grenztage: Stmk § 56 vom 7. 7. 2026 bis 31. 3. 2027, davor und danach nicht gelesen; Raufußhahn 30. 9. im Fenster,
1. 10. nicht; Meldung ab Freitag, 23. 10. 2026, mit Samstagen 2. 11., ohne 4. 11.; Tir Meldung ab 1. 10. bis 12. 10.; § 37c und
§ 40 Abs 5 ab 16. 10.; Anzeige für den 16. 10. bis 2. 10.

## Funde

### Klasse 1

1. **Jährlingsbock anstelle eines Bocks der Klasse III.** `StmkJagdG.Abschuss.ersatzErlaubt ⟨2026,10,1⟩ .rehBockIII
   .rehJaehrlingsbock` fällt in den letzten Zweig und gibt `some nein`. Der Docstring sagt: „Ob ein Jährlingsbock zu den Klassen
   I bis III zählt, sagt der Text nicht: bei diesen Vertauschungen `offen`“. Zählt er zur Klasse III, ist er der geplante Bock
   selbst; § 56 Abs 3f verbietet hier nichts ausdrücklich. Die umgekehrte Richtung gibt `offen`, ebenso die Klassen I und II.
   *Vorschlag:* `.rehBockIII, .rehJaehrlingsbock => offen` und ein Beispiel dazu.

### Klasse 2

2. **`massnahmen` sagt beim Überschreiten das Falsche.** `StmkJagdG.Abschuss.massnahmen .hoechst false …` gibt `[]`, der
   Docstring sagt „Beim Höchstabschuss ist nichts zu verfügen“. § 56 Abs 6 nimmt den Höchstabschuss nur aus den Folgen der
   Nichterfüllung aus; wer ihn überschreitet, ist nach § 77 strafbar („Übertretungen dieses Gesetzes“). Umgekehrt liefert ein
   Überschreiten beim Pflichtabschuss über `erfuellt = false` als `planErfuellt` den Ersatzabschuss, die Berücksichtigung des
   unterlassenen Abschusses und die Pachtauflösung, obwohl nichts unterlassen wurde.
   *Vorschlag:* Eingabe und Docstring als „Soll nicht erreicht“ (`unterschritten`) fassen, nicht als `erfuellt`; bei `[]` sagen,
   dass nur die Maßnahmen des Abs 6 gemeint sind und das Überschreiten unter § 77 fällt.
3. **Fangschuss mit der Faustfeuerwaffe.** `StmkJagdG.Verbote.kugelVerboten` hat keine Eingabe für den Fangschuss und gibt für
   eine Pistolenpatrone auf Rehwild (weit unter 1 000 J) `some true`. § 58 Abs 2 Z 1: „Faustfeuerwaffen (ausgenommen für den
   Fangschuss)“. Ob Z 3 auch den so erlaubten Fangschuss trifft, sagt der Text nicht.
   *Vorschlag:* Eingabe `fangschuss` mit Ausgang offen (`Wertung`) oder die Annahme „kein Fangschuss“ in Docstring und Dateikopf.
4. **Tirol: Auftrag nach § 52 fehlt.** `TirJagdG.Verbote.ankirrungVerboten` gibt `some true`, auch wenn die Behörde den Abschuss
   „unter Vorlage von Futtermitteln außerhalb von Fütterungsanlagen zur Ankirrung“ vorgeschrieben hat (§ 52 Abs 1 lit a und Abs 1a
   lit a Z 2). § 52 erlaubt so auch den Abschuss zur Nachtzeit; `nachtjagdVerboten` nennt bei `ausnahme` nur Verordnung und
   Bewilligung. Der Dateikopf erwähnt § 52 nicht.
   *Vorschlag:* Eingabe `auftrag` bei `ankirrungVerboten`, § 52 im Docstring von `ausnahme` nennen.
5. **`auswildernVerboten` gilt im Modell für jedes Wild.** § 58 Abs 2 Z 14 verbietet nur „das Auswildern gemäß § 59 Abs. 1a nach
   dem 31. Juli“, also von Fasan und Rebhuhn. Funktion und Docstring nennen die Arten nicht; `some false` vor August sagt auch
   nichts über die übrigen Voraussetzungen (§ 59 Abs 1: Bewilligung; Abs 1a: Alter bis 8 Wochen, Anmeldung).
   *Vorschlag:* im Docstring auf Fasan und Rebhuhn einschränken (oder Art als Eingabe) und sagen, dass nur der Termin geprüft ist.
6. **Frage `frage_tir_nicht_erfuellt` ist zu weit.** Die Antwort sagt, die Freigabe der Trophäenträger könne gekürzt werden, wenn
   „beim Rot- und Rehwild“ nicht erfüllt wurde. § 37b Abs 1 lit c zählt nur „hinsichtlich der weiblichen Stücke sowie der Kälber
   bzw. der Kitze“; wer nur bei Hirschen oder Böcken zurückbleibt, wird ungekürzt genehmigt.
   *Vorschlag:* in Frage und Antwort „bei weiblichen Stücken, Kälbern oder Kitzen“; Kürzung nur bei Rot- und Rehwild.

### Klasse 3

7. `frage_tir_mais` und der Befund zu `ankirrung_auch_andere`: Die Antwort „Nein“ nennt die Ausnahme nicht (§ 40 Abs 5: angezeigte
   Ankirrung von Rot- und Rehwild; § 52). *Vorschlag:* ein Satz dazu.
8. `frage_stmk_rehbock_vier`: Der Plan gilt für das Jagdjahr, nicht „für Oktober 2026“. Fallwild fehlt: Ein gefundener Rehbock
   II zählt nach § 56 Abs 4 mit. *Vorschlag:* „Ihr Plan für das Jagdjahr nennt …; es wurde auch kein Fallwild gefunden“.
9. `frage_stmk_schwarzwild_nacht`: Es fehlt „ausschließlich Schwarzwild“ (§ 58 Abs 3b Z 1); künstliche Lichtquellen bleiben
   verboten (Abs 2 Z 6). Das „Ja“ am Anfang liest sich für das Zielgerät als allgemein.
10. `frage_tir_vorlage`: Die Antwort beginnt mit „Offen ist nichts“, das verstehen Laien nicht. *Vorschlag:* „Bis Dienstag,
    7. April 2026; am 8. April ist es zu spät.“
11. Kopf von `Fragen/JagdAbschuss.lean`: „nur ab den dort genannten Geltungstagen“; die steirischen Antworten zum Plan gelten
    nur bis 31. März 2027.
12. `StmkJagdG.Verbote.nachtjagdVerboten` und `nachtzielgeraetErlaubt`: `some ja` bzw. `some false` setzen voraus, dass keine
    Genehmigung nach § 58 Abs 3 oder 3a besteht. Das steht nur im Dateikopf. *Vorschlag:* als Annahme in den Docstrings.
13. „Nicht modelliert“ unvollständig oder verstümmelt: `StmkJagdG/Verbote.lean` nennt Abs 2 Z 5 (außerhalb Abs 3b) und Z 6 nicht,
    ebenso nicht das Kirr- und Fütterungsverbot des § 50 Abs 5, 7 und 8; „9 Lappjagd (nur der Abstand)“ ist kein Satz.
    `TirJagdG/Verbote.lean` nennt von lit d Abklingeln, Flugzeuge und fahrende Kraftfahrzeuge nicht. `gruenvorlage` sagt nicht,
    dass eine Verordnung stattdessen eine Fotodokumentation anordnen kann (§ 38 Abs 3).
14. `StmkJagdG.Abschuss.erfuellt`: Abschüsse nach § 61 Abs 4 (Schadentiere: Schmaltiere, Schmalspießer) werden „auf den
    Abschussplan des laufenden Jagdjahres angerechnet“, anders als die nach Abs 1. *Vorschlag:* im Docstring sagen.
15. `massnahmen` führt die Strafe ohne Hinweis auf das Verschulden. VwGH 27. 5. 2010, 2008/03/0101: kein Verschulden, wenn die
    Erfüllung objektiv unmöglich ist. *Vorschlag:* in Kopf oder Docstring nennen. Im selben Kopf ist der Satz hinter Ra 2015/03/0020
    („Quelle, kein eigener Satz: Die Höhe der Strafe …“) ohne Zusammenhang mit dem Zitat.
16. `fallwildAngerechnet`: Fallwild, das nach Ende der Jagdzeit (Frist für die Erfüllung) bei nicht erfülltem Plan gefunden wird,
    rechnet die Funktion an. Der Text („bis zur Erfüllung“; Frist ist das Ende der Jagdzeit) lässt das offen. *Vorschlag:* als
    Lesart nennen.
17. Sätze, die nur eine Definition ausrollen, stehen ohne Kennzeichnung als Befund oder Schlüsselsatz: `reh_energie`,
    `fangschuss_schrot`, `ankirrung_auch_andere`, `nur_nichterfuellung`. Der Befund „Die Nacht beginnt eine Stunde nach
    Sonnenuntergang“ verweist auf `nacht_schwarzwild`; die Stunde zeigt `nacht_grenze`.

## Arbeitsblatt des Pakets (Stichproben)

* Stmk § 50: als „Schonzeit, ohne Wirkung“ geführt. § 50 regelt die Wildfütterung und enthält Verbote, darunter das Kirrverbot für
  Schalenwild außer Schwarzwild (13).
* Stmk § 61: „Abschüsse zusätzlich zum Plan“ gilt für Abs 1, nicht für Abs 4 (14).
* Tir § 52: als Ausnahme durch Bewilligung geführt, „nur im Nachtverbot als Eingabe“; wirkt auch auf die Ankirrung (4).

## Ohne Befund

Fassungen und Übergang (§ 84 Abs 26, Befristung des § 56, § 37b Abs 10, § 70 ab 1. April 2026), Planarten nach § 56 Abs 2 und 3d,
Ein-Prozent-Grenze, Energiewerte bei Jagdschüssen, Schrot, Nachtzeiten samt Grenzminute, Reviereinrichtungen, Wildfolge und
Anrechnung, Entscheidung nach § 37b, Meldefristen, § 37c Abs 1, § 40 Abs 5, Trophäenvorlage, Strafrahmen, der Tiroler Rechtssatz.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | Behoben: `ersatzErlaubt` gibt für Bock III gegen Jährlingsbock `offen`, mit Beispiel. |
| 2 | Behoben: `massnahmen` nimmt `sollNichtErreicht`; Docstring sagt, dass das Überschreiten nicht erfasst ist, aber strafbar sein kann. |
| 3 | Behoben: `kugelVerboten` hat die Eingabe Fangschuss mit Faustfeuerwaffe; unter der Mindestenergie `offen`. |
| 4 | Behoben: `ankirrungVerboten` hat die Eingabe `behoerdlicherAuftrag` (§ 52). |
| 5 | Behoben: `auswildernVerboten` gilt nur für Fasan und Rebhuhn, sonst `none`. |
| 6 | Behoben: Frage und Antwort nennen weibliche Stücke, Kälber und Kitze. |
| 7 bis 10 | Behoben in Frage, Befund und Antworttexten. |
| 11 | Unverändert: die Geltung bis 31. März 2027 steht im Modulkopf, auf den der Kopf der Fragen verweist. |
| 12, 13, 16 | Behoben in Docstrings und unter „Nicht modelliert“. |
| 14, 15 | Behoben in den Docstrings von `erfuellt` und `massnahmen`. |
| 17 | Teilweise: der Befund zur Nachtzeit nennt nun `nacht_grenze`. Die übrigen Sätze prüfen Grenzen an Beispielen und bleiben. |
