# Review: Prospekt-VO Art 1 Abs 4 (KMG)

Unabhängige Prüfung. Grundlage: konsolidierter Text 5. 6. 2026, VO (EU) 2024/2809 Art 1 Nr 1 und Art 4.

## Schritt 1: Antworten nur aus dem Text (vor dem Blick in den Code)

- a) 8 Mio, Mindeststückelung 100 000 EUR: ja, befreit nach lit c (keine weitere Bedingung, „von 100 000“ schließt den Betrag ein).
- b) Beschäftigte mit Dokument: ja (lit i), wenn Arbeitgeber oder verbundenes Unternehmen, (ehemalige) Führungskräfte/Beschäftigte, Dokument mit Anzahl, Art, Gründen und Einzelheiten.
- c) 150 nicht qualifizierte Personen je Staat: nein (149 ja); genau 30 %: nein; 17 Monate: nein, 18: ja (übrige db-Bedingungen); genau 150 Mio: nein;
  Übernahme-Tausch mit Nichtdividendenwerten: nicht nach lit f (Abs 6a); Anhang-IX-Dokument mit 12 Seiten: Bedingung nicht erfüllt (Lesart: Überlänge nimmt die Ausnahme);
  3. 12. 2024: da/db gelten noch nicht; 4. 12. 2024: gelten (20. Tag nach Veröffentlichung 14. 11. 2024, Art 4).
- Überraschungsfälle: lit d „ab“ 100 000 je Anleger und je Angebot; lit b zählt je Mitgliedstaat; lit k „nicht übersteigt“ (genau an der Schwelle befreit);
  lit g nur Dividendenwerte, kein umgekehrter Erwerb, Notierung der Übernehmenden oder Gespaltenen; lit j verlangt alle Merkmale samt Zusammenrechnung.

## Schritt 2: Vergleich mit dem Modell

Die Antworten aus Schritt 1 stimmen mit dem Modell überein (Grenzen 150, 30 %, 18 Monate, 150 Mio, 100 000; Abs 6a/6b; 3./4. 12. 2024; 12 Seiten `offen` als ausgewiesene Lesart).
Kein Fund der Klasse 1. Die Wortlautzitate in „…“ im Kopf von `KMG/ProspektVO.lean` stehen wörtlich im konsolidierten Text; lit. a bis d stimmen mit der Stammfassung überein.
Die Voraussetzungen von lit. e bis k und Abs 6a/6b sind als Eingaben vorhanden, erfunden ist keine. Nicht gebaut; Art 49 Abs 2 lag nicht vor und ist nicht geprüft.
Prüfblatt, „keine Wirkung“ nachgelesen: Abs 3 (durch VO 2024/2809 Art 1 Nr 1 lit. a gestrichen), Abs 5 (nur Zulassung), Abs 7 (delegierte Rechtsakte): zutreffend.

## Funde

1. **Klasse 2, `KMG/ProspektVO.lean`, `AngabenDa`/`AngabenDb.dokumentHinterlegtUndVeroeffentlicht` (`litDa`, `litDb`):** Ziffer iii verlangt die Veröffentlichung nach Art 21 Abs 2 „zur gleichen Zeit wie“ die Verfügbarkeit bei der Behörde.
   Feld, Docstring und Kopfzitat (abgeschnitten mit „und veröffentlicht“) nennen die Gleichzeitigkeit nicht; ein später veröffentlichtes Dokument kann als `ja` durchgehen.
2. **Klasse 2, ebenda, Befunde, „genau 18 Monate Zulassung genügen für lit. db (`litDb_grenze`)“:** Der Satz beweist nur `< 18 → nein`. Dass 18 genügen, zeigt allein das `example` zu `beispielDb`. Satz ergänzen oder Text ändern.
3. **Klasse 2 (klein), ebenda, `litDa`/`litDb`:** Sprache und leserliche Aufmachung sind im Unterabsatz wie die Seitenzahl Pflicht („muss“). Sie stehen nur unter „Nicht modelliert“; der Docstring nennt nicht, dass `ja` sie als erfüllt annimmt.
4. **Klasse 3 (Gate rot), `AustrianLawLean.lean`, `site/module.md`:** `python3 tools/module_erzeugen.py --pruefen` scheitert: Import von `KMG.ProspektVO` und Tabellenzeilen fehlen.
5. **Klasse 3, Satznamen nicht eindeutig:** `KMG.ProspektVO.tatfrage_ja_gdw`/`tatfrage_nein_gdw` heißen wie Sätze in `KMG.Prospektpflicht`; `vor_fassung_offen` gibt es schon in `IntG/Zielgruppen.lean`.
   Die Befunde und Modultabellen nennen sie ohne Modul (AGENTS.md: eindeutig).
6. **Klasse 3, `KMG/Prospektpflicht.lean`, `tatfrage_kleinanleger_nein`:** Name sagt `nein`, mit Voreinstellung ist die Tatfrage beim Kleinanlegerangebot jetzt `offen`.
7. **Klasse 3, `CORRECTIONS.md`:** Die Verhaltensänderung an einem veröffentlichten Modell (Issues #794, #795) hat keine Zeile.
8. **Klasse 4, `KMG/Prospektpflicht.lean`, Befund „Verhaltensänderung“:** beschreibt für Angebote nur mit Mindestbetrag/Stückelung nur die Tatfrage; das Ergebnis ändert sich bei `beseitigtPflicht = ja` von `anlageDVorbehaltlichVO` zu `befreitNachVO`.
9. **Klasse 4, ebenda, Rechenbeispiel zu den Grenzen:** die Zeile `… .offen .nein = .prospektAnlageD` steht zweimal (die zweite sollte vermutlich die Voreinstellung oder `.nein` prüfen).

Hinweis: Während der Prüfung wurde `KMG/ProspektVO.lean` geändert (Art 1 Abs 2 unter „Nicht modelliert“ ergänzt); das ist berücksichtigt.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | `dokumentHinterlegtUndVeroeffentlicht`: Docstring und Kopfzitat (lit. da Ziffer iii) nennen die gleichzeitige Veröffentlichung nach Art 21 Abs 2. |
| 2 | Neuer Satz `litDb_ab_18` mit Beispiel; der Befund nennt beide Richtungen. |
| 3 | Neue Eingabe `formUndSprache` in `AngabenDa` und `AngabenDb`; ein Verstoß ergibt wie die Seitenzahl `offen` (Lesart im Kopf). |
| 4 | Importe und Modultabelle mit `tools/module_erzeugen.py` erzeugt. |
| 5 | Sätze in `KMG/ProspektVO.lean` heißen `weitere_nein_gdw`, `weitere_ja_gdw`, `weitere_vor_fassung_offen`. |
| 6 | `tatfrage_kleinanleger_nein` heißt `tatfrage_grenzfaelle`. |
| 7 | Zeile in `CORRECTIONS.md`. |
| 8 | Verhaltensänderung bei bejahter Rechtsfrage ergänzt. |
| 9 | Doppelte Zeile entfernt. |
