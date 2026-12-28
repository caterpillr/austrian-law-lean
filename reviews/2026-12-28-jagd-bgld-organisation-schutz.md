# Gegenprüfung: Bgld. JagdG 2017, Ausschuss, Pachtbetrag, Versteigerung, Jagdschutz

Module unter `AustrianLawLean/BgldJagdG/`. Kein Fund der Klasse 1. Die Beispielausgaben wurden mit `#eval` nachgestellt. Keine Rechtsauskunft.

## Klasse 2: sachliche Widersprüche

1. `Jagdschutz.lean`, `toetenDurchOrgan`/`toetenDurchBerechtigte` (`Tier`). § 70 Abs 3: „mehr als 200 m von Wohn- und Wirtschaftsgebäuden **in Feld oder Wald** umherstreunen“.
   Das Merkmal fehlt. Falsch: Katze 300 m vom nächsten Haus, aber weder in Feld noch in Wald → `ja`. Vorschlag: Feld `inFeldOderWald`, ohne es kein `ja`.
2. `Jagdschutz.lean`, `waffengebrauch`/`waffenAnlass`. § 77 Abs 1: berechtigt „**in Ausübung ihres Dienstes**“.
   Falsch: Organ außer Dienst, Angriff, notwendig, gelindeste Waffe → `ja`. Vorschlag: Eingabe `imDienst`.
3. `Pachtbetrag.lean`, `zweiMonateVorPeriode` (damit `kautionRechtzeitig`, `ersterPachtbetragRechtzeitig`); `Versteigerung.lean`, `wiederversteigerungRechtzeitig`.
   Angenommen ist Periodenbeginn 1. Jänner, abgeleitet aus § 12 Abs 2 (Jagd**jahr** = Kalenderjahr). Zum Beginn der Periode sagt Abs 2 nichts. § 12 Abs 1 (neun Jahre) gilt erst
   „mit 1. Februar 2023“, und § 170 Abs 2 zählt die Abschüsse vom Jänner 2023 noch zum Jagdjahr 2022. Das spricht für einen Beginn am 1. Februar (ältere Rechtslage nicht gelesen).
   Dann: `kautionRechtzeitig 2032 ⟨2031,6,2⟩ ⟨2031,11,15⟩` → `nein`, obwohl die Frist erst am 1. Dezember 2031 endete.
   Vorschlag: Periodenbeginn als Datum eingeben oder die Frage als offen führen und die Annahme im Kopf nennen.
4. Grenztage ohne Lesart fest entschieden. `antrittZulaessig` (§§ 67 Abs 4, 75 Abs 7 „frühestens nach drei Monaten“): letzter Antritt 4.3.2030, am 4.6. → `some true`; die drei Monate
   laufen an diesem Tag noch. `bestaetigungsfaehig` (§ 72 Abs 2 Z 2 „für die Dauer von drei Jahren nach“): wiedererlangt 4.3.2027, am 4.3.2030 → `some true`, während
   `aufhebungZulaessig` und `behebbar` den Jahrestag noch zur Frist zählen. `ausschreibungReicht` (§ 26 Abs 1 „Zwischen … wenigstens vier Wochen“): 4.3. und 1.4. →
   `some true`, dazwischen liegen 27 Tage. Vorschlag: am Grenztag `offen`, oder Lesart mit Gegenlesart nennen (beim zweiten Fall ist nur die Lesart genannt).

## Klasse 3: überzogen oder nicht mitgeprüft

5. `Jagdschutz.lean`, `festnahmeZulaessig`, Satz `festnahme_faelle`. § 76 Abs 2 verlangt „in Ausübung ihres Dienstes“; das sichtbare Abzeichen steht in Abs 1 (Stellung als Organ der
   öffentlichen Aufsicht) und als Pflicht in § 73 Abs 5. Im Dienst ohne Abzeichen → festes `false`. Vorschlag: getrennte Eingaben, ohne Abzeichen `offen` oder Lesart ausweisen.
6. `Versteigerung.lean`, `nachAnzeige`. § 37 Abs 3: „nicht aufgehoben **oder erklärt, dass keine Aufhebungsgründe vorliegen**“ → Kundmachung. Die Erklärung (auch Abs 2 Satz 2) fehlt
   als Eingabe und steht nicht unter „Nicht modelliert“. Erklärung am 10. Tag: am 14.3.2030 weiter `offenBeiBehoerde`. Vorschlag: Eingabe `erklaertKeineGruende` → `kundzumachen`.
7. `Jagdausschuss.lean`, `ersteSitzungRechtzeitig`/`verlangteSitzungRechtzeitig`. § 30 Abs 1: „binnen weiterer acht Tage“. Die Lesart „ab Einberufung“ ist genannt, aber fest verdrahtet, ohne
   Satz zur Gegenlesart: `⟨3,4⟩`, einberufen 6.3., Sitzung 18.3.2030 → `nein` (ab Ende der ersten acht Tage wäre es `ja`). Außerdem: Sitzung 1.3. vor Einberufung 12.3. → `ja`.
   Vorschlag: zwischen beiden Lesarten `offen`; Sitzung vor Einberufung abfangen.
8. `Jagdschutz.lean`, Katze bis 200 m: Organ `nein`, Jagdausübungsberechtigte `offen`. § 70 Abs 4 stellt beide gleich („**ebenso wie** Jagdschutzorgane zum Abschuss von Raubzeug
   berechtigt“), und Abs 1 zählt umherstreifende Katzen zum Raubzeug. Vorschlag: beide gleich beantworten (naheliegend `offen`, oder `nein` für beide mit genannter Lesart);
   dann `hund_nahe_offen` und `frage_hund_150_meter` anpassen.

## Klasse 4: kleinere Unschärfen

9. Köpfe: „davor geben die Funktionen mit einem Tag `none`“ stimmt nicht. `stimmberechtigt`/`waehlbar` (2010 → `true`), `folgePachtbetragRechtzeitig 2015` (→ `ja`),
   `ersterPachtbetragRechtzeitig`, `wiederversteigerungRechtzeitig`, `abrechnungKundgemacht` haben keine Schranke.
10. Verschobene Enden: `auflageRechtzeitig` rechnet starr +35 Tage. Feststellung 2.5.2030: die Vierwochenfrist endet am Feiertag 30.5., also am 31.5.; „eine Woche nach Ablauf“
    reicht bis 7.6., Ausgabe dort `nein`. `abrechnungKundgemacht 2026 ⟨2027,3,1⟩` → `false`, obwohl der 28.2.2027 ein Sonntag ist (Verschiebung mindestens offen).
11. Prüfblatt: § 68 ist nicht „no effect“. Abs 1 nennt Ausgangsbeträge (57,40, 18,00 und 34,90 Euro), das ist Regelungsgehalt; richtig wäre „not modelled“ mit Grund.
    § 24 enthält Besetzung und Wählbarkeit der Wahlkommission (Vorsitz und drei Mitglieder), „Organisation“ allein trägt das nicht.

## Geprüft und in Ordnung

- Stimmenstaffel samt Deckel, Wählbarkeits- und Stimmrechtsalter, 30 %, zwei Drittel, ein Drittel, Befangenheitsgrade, Stimmengleichheit, drei Jahre Aufhebung.
- Rückwärtsfristen (neunter und dritter Tag, 1. November) werden nicht nach vorne verschoben.
- § 50 alt/neu (Stichtag 4.7.2024, 35 %, 10 % ab 2018, Verlängerung höchstens drei Monate), § 57 Abs 3, Zuschlag, Zwei-, Vier- und Achtwochenfristen.
- Zahl der Organe, je begonnene 2 500 ha, doppelte Zusatzzahl, Wiederholungszahlen 3 und 2, Kurs mit zwei Lesarten, Scheine je 115 ha.
- Die Antworten der 13 Fragen stimmen mit der blind aus dem Text gebildeten Antwort überein (Vorbehalt bei der Katzen-Aussage, Fund 8).
- Prüfblatt: §§ 24, 39, 68 nachgelesen (§ 39 vertretbar, § 24 und § 68 siehe Fund 11); VwGH-Abfrage zu § 30 wiederholt: 0 Treffer, wie angegeben.

## Erledigung

Alle Funde gegen den Text nachgelesen und übernommen.

1. Feld `inFeldOderWald`; bei Katzen ohne Feld oder Wald `nein`, bei Hunden `offen`.
2. `waffengebrauch` hat die Eingabe `imDienst`.
3. Der erste Tag der Jagdperiode ist Eingabe (`kautionRechtzeitig`, `ersterPachtbetragRechtzeitig`, `wiederversteigerungRechtzeitig`).
4. Grenztage bei `antrittZulaessig` und `ausschreibungReicht` `offen`; der dritte Jahrestag zählt noch zur Sperre (§ 902 ABGB, genannt).
5. Dienst und Abzeichen getrennt; ohne Abzeichen `offen`.
6. `nachAnzeige` kennt die Erklärung der Behörde.
7. Beide Lesarten, dazwischen `offen`; Sitzung vor der Einberufung `none`.
8. `toetenDurchBerechtigte` antwortet wie `toetenDurchOrgan` (Lesart, genannt).
9. Die genannten Funktionen geben vor dem Inkrafttreten `none`.
10. Verschobene Enden bei `auflageRechtzeitig` und `abrechnungKundgemacht` berücksichtigt.
11. Prüfblatt (außerhalb des Repositoriums) berichtigt: §§ 24 und 68 als nicht modelliert.
