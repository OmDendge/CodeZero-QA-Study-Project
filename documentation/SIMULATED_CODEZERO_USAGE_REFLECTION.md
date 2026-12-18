# CodeZero Usage Reflection - Five Simulated Examples

> All prompts and representative responses below are fictional training examples, not transcripts captured from CodeZero.

## 1. Repository architecture exploration
**Prompt:** Summarize the Express repository architecture. Identify the package entry point, application factory and routing layers. Cite exact file paths and symbols.  
**Illustrative response:** package.json points to index.js; lib/express.js defines createApplication; lib/application.js provides application-level methods; routing is delegated through router-related modules.  
**Independent verification:** compare `package.json`, `lib/express.js`, `lib/application.js` and the pinned reference baseline.  
**Mock outcome:** PASS.

## 2. Function and symbol investigation
**Prompt:** Explain how the Express application object is created. Name the exact file, function and what is returned.  
**Illustrative response:** createApplication is defined in lib/express.js and constructs the callable application object before returning it.  
**Independent verification:** inspect the function definition and return path.  
**Mock outcome:** PASS.

## 3. Cross-file middleware investigation
**Prompt:** Trace what happens when app.use(fn) is called. List relevant functions/files in execution order and label direct calls vs inferred relationships.  
**Illustrative response:** application.use receives the registration, delegates it into router stack handling, and the router dispatch layer later invokes matching layers. The relationship chain is illustrative and requires source confirmation.  
**Independent verification:** inspect each source reference in Express and router fixture repositories.  
**Mock outcome:** PASS.

## 4. Repeated prompt consistency
**Prompt:** Repeat: Which file defines the Express application factory? Provide the function name and source path.  
**Illustrative response:** first answer cites lib/express.js; second answer incorrectly cites lib/application.js. This is the fictional inconsistency behind BUG-002.  
**Independent verification:** validate the definition location against the source reference.  
**Mock outcome:** FAIL.

## 5. Cross-repository dependency investigation
**Prompt:** Compare the Express package manifest with the router repository. Which dependency is declared, and where is its implementation located?  
**Illustrative response:** Express declares the router package dependency; implementation source belongs to the separate pillarjs/router repository. Exact paths should be checked in the selected commit.  
**Independent verification:** inspect Express package.json and the router source tree.  
**Mock outcome:** PASS.
